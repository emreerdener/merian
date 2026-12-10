# watchOS Integration

Naturebook ships a companion watchOS target (`apps/watch/MerianWatch/`) that
records a 15-second clip and sends it through WatchConnectivity.

> The Watch owns recording and dispatch. An iPhone receiver for this envelope is
> still pending.

## Architecture

```
[Apple Watch]
    │
    │  AVAudioRecorder (15s AAC window)
    │  + CoreLocation (GPS)
    │  + WeatherKit (conditions)
    │
    ▼
[WatchAcousticManager]
    │
    ├─ WCSession.sendMessage (foreground — immediate delivery)
    └─ WCSession.transferUserInfo (background — queued delivery)
            │
            ▼
    [iPhone OfflineQueueManager]  ← NOT YET IMPLEMENTED
            │
            ▼
    [/identify-multimodal Edge Function]
```

## `WatchAcousticManager`

`WatchAcousticManager` is a `@MainActor ObservableObject` declared in
`apps/watch/MerianWatch/WatchAcousticManager.swift`. It is the sole business
logic class in the watchOS target, injected into `ContentView` as an
`@EnvironmentObject`.

### Responsibilities

- Requests microphone permission when the user taps Capture Acoustics, then
  requests location access after microphone permission is granted
- Manages `AVAudioSession` lifecycle (category: `.record`, mode: `.measurement`)
- Captures a 15-second M4A audio window via `AVAudioRecorder`
- Fetches a single GPS fix from `CLLocationManager` (stops immediately after
  first update to conserve battery)
- Assembles an identification payload with audio + GPS + weather + locale
  context
- Delivers the payload to the iOS app via `WatchConnectivity`
- **Purges the temporary `.m4a` file from watchOS storage immediately after
  encoding** — prevents storage bloat on constrained watch storage

### Published State

| Property             | Type                    | Meaning                                           |
| -------------------- | ----------------------- | ------------------------------------------------- |
| `isRecording`        | `Bool`                  | `true` while the 15-second audio window is open   |
| `isProcessing`       | `Bool`                  | `true` while encoding and dispatching the payload |
| `authorizationState` | `CLAuthorizationStatus` | Current location permission status                |

### Capture Flow

1. `startAcousticCapture()` is called from the UI tap
2. After permission is granted, the manager configures the audio session and
   calls `record(forDuration: 15.0)`. If the recorder refuses to start, the
   Watch stays idle and the user can try again. The manager stops location
   updates and requests removal of that attempt's temporary file and
   deactivation of the audio session.
3. When recording starts, the Watch shows “Recording...” and plays the start
   haptic.
4. The delegate matches the completed recording URL to the active attempt. Late
   callbacks for an earlier clip leave the active clip alone.
5. A successful completion plays the existing success haptic.
6. `processPayload(fileURL:)` encodes the audio as base64 and dispatches via
   WatchConnectivity
7. The `.m4a` temp file is deleted inside a `defer` block regardless of dispatch
   success

## Payload Schema

The payload delivered to the iPhone via `WCSession` is a watch handoff envelope.
It is not yet consumed by iOS, and the eventual receiver should translate it
into Merian's current non-visual `/identify-multimodal` request shape:

```json
{
  "audioData": "<base64-encoded M4A watch recording>",
  "currentMonth": 4,
  "deviceLocale": "en_US",
  "gpsLatitude": 37.7749,
  "gpsLongitude": -122.4194,
  "gpsElevation": 42.5,
  "weatherCondition": "Clear",
  "weatherTemperatureF": 68.2
}
```

Each recording requests its own location fix after permission is granted. The
Watch accepts a fix measured during that acquisition and uses weather returned
for that fix. Before the first handoff it checks the current location
authorization and precision. If permission was revoked or precision was reduced
during acquisition, audio still goes through with month and locale. A failed
foreground send reuses the same envelope for background delivery.

## WatchConnectivity Delivery

`WatchAcousticManager` uses a two-tier delivery strategy:

**Foreground (preferred):**

```swift
session.sendMessage(payload, replyHandler: nil) { error in
    // Falls back to background on failure
    self.session?.transferUserInfo(payload)
}
```

**Background (fallback):** `transferUserInfo` queues the payload for delivery
the next time the iPhone app is reachable. This is the path used when the iPhone
is locked, out of Bluetooth range, or the Merian app is not running.

## iOS Receiver (Not Yet Implemented)

The iPhone side requires a `WCSessionDelegate` that:

1. Implements `session(_:didReceiveMessage:)` for foreground payloads
2. Implements `session(_:didReceiveUserInfo:)` for background-queued payloads
3. Converts or transcodes the watch `.m4a` handoff into the supported non-visual
   audio flow
4. Forwards the payload into `OfflineQueueManager` as an acoustic identification
   job routed through `/identify-multimodal`

The iPhone currently has no handler to enqueue an identification from this Watch
envelope.

## Platform Constraints

- **Storage**: The temporary `.m4a` recording buffer is written to
  `FileManager.default.temporaryDirectory` and deleted immediately after base64
  encoding. watchOS temporary storage is not cleared automatically between
  sessions.
- **Battery**: `CLLocationManager.stopUpdatingLocation()` is called immediately
  after the first GPS fix to prevent the location radio from running during the
  full recording window.
- **Session**: `WCSession` is activated in `init()` and reused for the lifetime
  of the `WatchAcousticManager` instance.
- **Audio quality**: 44.1 kHz, mono, AAC High quality — sufficient for
  species-level acoustic identification.
