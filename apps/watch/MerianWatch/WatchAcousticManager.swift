import Foundation
import AVFoundation
import CoreLocation
import WeatherKit
import WatchKit
import WatchConnectivity

private struct WatchConnectivityPayload: @unchecked Sendable {
    let value: [String: Any]
}

@MainActor
class WatchAcousticManager: NSObject, ObservableObject, AVAudioRecorderDelegate, CLLocationManagerDelegate, WCSessionDelegate {
    @Published var isRecording: Bool = false
    @Published var isProcessing: Bool = false
    @Published var authorizationState: CLAuthorizationStatus = .notDetermined
    
    private var audioRecorder: AVAudioRecorder?
    private var locationManager = CLLocationManager()
    private struct LocationRequest {
        let startedAt: Date
        var accuracy: CLAccuracyAuthorization
        var fix: CLLocation?
        var weather: Weather?
    }
    private var awaitsLocationPermission = false
    private var locationRequest: LocationRequest?
    private var session: WCSession?
    private var isRequestingRecordPermission: Bool = false
    
    override init() {
        super.init()
        locationManager.delegate = self
        setupWatchConnectivity()
    }
    
    private func setupWatchConnectivity() {
        if WCSession.isSupported() {
            session = WCSession.default
            session?.delegate = self
            session?.activate()
        }
    }
    
    nonisolated func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        print("WCSession globally active: \(activationState.rawValue)")
    }
    
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        let accuracy = manager.accuracyAuthorization
        Task { @MainActor in
            self.observeAuthorization(manager, status: status, accuracy: accuracy)
        }
    }

    private func observeAuthorization(_ manager: CLLocationManager, status: CLAuthorizationStatus, accuracy: CLAccuracyAuthorization) {
        guard manager === locationManager else { return }
        authorizationState = manager.authorizationStatus
        let liveAccuracy = manager.accuracyAuthorization
        guard awaitsLocationPermission || locationRequest != nil else { return }
        if status == .notDetermined && awaitsLocationPermission { return }
        guard Self.authorized(status), Self.authorized(authorizationState),
              Self.permits(accuracy, under: liveAccuracy) else {
            endLocationAcquisition()
            return
        }

        if let request = locationRequest {
            guard Self.permits(request.accuracy, under: accuracy) else {
                endLocationAcquisition()
                return
            }
            locationRequest?.accuracy = liveAccuracy
        } else {
            awaitsLocationPermission = false
            locationRequest = LocationRequest(startedAt: Date(), accuracy: liveAccuracy)
            manager.startUpdatingLocation()
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let status = manager.authorizationStatus
        let accuracy = manager.accuracyAuthorization
        Task { @MainActor in
            guard self.locationManager === manager else { return }
            self.observeAuthorization(manager, status: status, accuracy: accuracy)
            guard let request = self.permittedRequest, request.fix == nil,
                  let location = locations.last(where: { $0.timestamp >= request.startedAt && $0.horizontalAccuracy >= 0 }) else { return }
            self.locationRequest?.fix = location
            manager.stopUpdatingLocation()
            do {
                let weather = try await WeatherService.shared.weather(for: location)
                guard self.locationManager === manager, self.permittedRequest?.fix === location else { return }
                self.locationRequest?.weather = weather
            } catch {
                print("Failed to fetch WeatherKit context for watch: \(error)")
            }
        }
    }

    private static func authorized(_ status: CLAuthorizationStatus) -> Bool {
        status == .authorizedAlways || status == .authorizedWhenInUse
    }

    private static func permits(_ measured: CLAccuracyAuthorization, under current: CLAccuracyAuthorization) -> Bool {
        switch measured {
        case .fullAccuracy: current == .fullAccuracy
        case .reducedAccuracy: current == .fullAccuracy || current == .reducedAccuracy
        @unknown default: false
        }
    }

    private var permittedRequest: LocationRequest? {
        guard let request = locationRequest, Self.authorized(locationManager.authorizationStatus),
              Self.permits(request.accuracy, under: locationManager.accuracyAuthorization) else { return nil }
        return request
    }

    private func endLocationAcquisition() {
        locationManager.stopUpdatingLocation()
        awaitsLocationPermission = false
        locationRequest = nil
    }

    func startAcousticCapture() {
        guard !isRecording, !isProcessing, !isRequestingRecordPermission else { return }
        isRequestingRecordPermission = true

        // Keep the system prompt attached to the explicit Capture Acoustics action.
        AVAudioApplication.requestRecordPermission { [weak self] granted in
            Task { @MainActor in
                guard let self else { return }
                self.isRequestingRecordPermission = false
                guard granted else { return }
                self.beginAcousticCapture()
            }
        }
    }

    private func beginAcousticCapture() {
        // A late delegate or weather response belongs to its original recording.
        locationManager.delegate = nil
        locationManager = CLLocationManager()
        locationRequest = nil
        awaitsLocationPermission = true
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
        observeAuthorization(locationManager, status: locationManager.authorizationStatus, accuracy: locationManager.accuracyAuthorization)

        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.record, mode: .measurement)
            try session.setActive(true)
            
            let tempDir = FileManager.default.temporaryDirectory
            let fileName = "\(UUID().uuidString).m4a"
            let url = tempDir.appendingPathComponent(fileName)
            
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 44100.0,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            let recorder = try AVAudioRecorder(url: url, settings: settings)
            recorder.delegate = self
            guard recorder.record(forDuration: 15.0) else {
                recorder.delegate = nil
                _ = recorder.deleteRecording()
                endLocationAcquisition()
                try? session.setActive(false)
                return
            }
            audioRecorder = recorder
            isRecording = true
            
            // Provide physical watchOS feedback to indicate recording start
            WKInterfaceDevice.current().play(.start)
            
        } catch {
            endLocationAcquisition()
            print("Failed to initialize watchOS acoustic capture: \(error)")
            isRecording = false
        }
    }
    
    nonisolated func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        let completedURL = recorder.url
        Task { @MainActor in
            guard self.audioRecorder?.url == completedURL else { return }
            self.audioRecorder = nil
            self.isRecording = false
            guard flag else {
                self.endLocationAcquisition()
                return
            }

            // Provide success thump alerting user audio is complete
            WKInterfaceDevice.current().play(.success)
            self.isProcessing = true
            
            await self.processPayload(fileURL: completedURL)
        }
    }
    
    private func processPayload(fileURL: URL) async {
        defer {
            // CRITICAL: Prevent watchOS storage bloat by manually wiping the temporary recording buffer.
            do {
                try FileManager.default.removeItem(at: fileURL)
                print("Successfully purged temporary .m4a buffer from Apple Watch.")
            } catch {
                print("Failed to securely delete temporary watchOS audio memory: \(error)")
            }
            self.endLocationAcquisition()
            self.isProcessing = false
        }
        
        do {
            let base64Audio = try await Task.detached(priority: .utility) {
                try Data(contentsOf: fileURL, options: [.mappedIfSafe]).base64EncodedString()
            }.value
            
            var payload: [String: Any] = [
                "audioData": base64Audio,
                "currentMonth": Calendar.current.component(.month, from: Date()),
                "deviceLocale": Locale.current.identifier
            ]
            
            if let request = permittedRequest, let fix = request.fix {
                payload["gpsLatitude"] = fix.coordinate.latitude
                payload["gpsLongitude"] = fix.coordinate.longitude
                payload["gpsElevation"] = fix.altitude
                if let weather = request.weather {
                    payload["weatherCondition"] = weather.currentWeather.condition.description
                    payload["weatherTemperatureF"] = weather.currentWeather.temperature.converted(to: .fahrenheit).value
                }
            }

            print("Successfully encoded WatchOS Payload! Keys: \(payload.keys)")
            let sendablePayload = WatchConnectivityPayload(value: payload)
            
            // Dispatch completely over WatchConnectivity explicitly bridging to the iPhone OfflineQueueManager
            if let session = self.session, session.isReachable {
                session.sendMessage(sendablePayload.value, replyHandler: nil) { error in
                    print("Foreground WCSession Error. Transitioning to background transport: \(error)")
                    WCSession.default.transferUserInfo(sendablePayload.value)
                }
            } else {
                session?.transferUserInfo(sendablePayload.value)
            }
            
        } catch {
            print("Failed to encode acoustic payload: \(error)")
        }
    }
}
