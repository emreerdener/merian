# iOS App Transport Security Contract

Naturebook uses the platform App Transport Security (ATS) defaults for the main
iOS application. The app has no global, media, web-content, local-network, or
domain-scoped transport exception. Every app-configured remote origin and every
backend-supplied remote media URL must be credential-free HTTPS before it is
handed to URLSession, AVFoundation, or SwiftUI image loading.

This contract follows Apple's
[guidance for preventing insecure network connections](https://developer.apple.com/documentation/security/preventing-insecure-network-connections).
Apple documents that
[`NSAllowsArbitraryLoads`](https://developer.apple.com/documentation/bundleresources/information-property-list/nsapptransportsecurity/nsallowsarbitraryloads)
disables ATS restrictions for most connections and requires App Review
justification. Naturebook does not use that exception.

## Source contract

- `apps/ios/Merian/Configuration/Info.plist` must not enable
  `NSAllowsArbitraryLoads`, `NSAllowsArbitraryLoadsForMedia`,
  `NSAllowsArbitraryLoadsInWebContent`, or `NSAllowsLocalNetworking` and must
  not contain `NSExceptionDomains`.
- `SUPABASE_URL` must resolve to a credential-free HTTPS origin. The tracked
  source plist may contain the Xcode build-setting placeholder; the archived
  plist may not.
- `SecureTransportPolicy` is the shared application boundary for untrusted or
  remotely supplied URL strings. `httpsURL(from:)` requires an HTTPS scheme, a
  nonempty host, and no embedded username or password.
- `localFileOrHTTPSURL(from:)` accepts app-owned local paths and file URLs, but
  admits only HTTPS when the input has a remote scheme.
- Signed R2 upload/download URLs, Edge endpoints, avatars, remote observation
  media, and reference media are validated at the boundary that first turns
  their string representation into a network URL. ATS remains the independent
  operating-system backstop.
- The authenticated scan-admission PostgREST preview may dispatch only through
  `MerianNetworkClient.performPinnedScanAdmissionPreviewRequest`. That bridge
  admits the exact configured Supabase RPC route only with a nonempty bearer
  credential and nonempty anon API key, and reuses `PinnedNetworkTransport`; it
  cannot create a separate bearer-token session.

## Supabase server-trust boundary

Every build configuration uses the platform's default certificate and hostname
validation for `supabase.co` and its true subdomains, exactly as for every other
HTTPS origin. `MerianTLSDelegate` in
`apps/ios/Merian/Core/Network/Transport/PinnedNetworkTransport.swift` returns
default handling for every challenge it receives. Untrusted, expired, or
wrong-host certificates still fail closed in the operating system.

The app must not embed leaf, intermediate, or root certificate hashes. Supabase
owns that certificate and can replace it, or its issuer, without notice. Earlier
Release builds also required one of two embedded hashes. A certificate issued on
December 22, 2026 came from a new intermediate and matched neither, so Release
builds rejected the production backend. Debug builds skipped the check, so the
ordinary test suites could not detect it. The accepted trade-off is that the app
relies on the platform trust store and no longer rejects a publicly trusted but
mis-issued certificate.

Debug and Release must keep the same trust behavior. Do not add a build-specific
branch, an ATS exception, or a custom acceptance path. The `Pinned` type names
are historical and describe the shared session owner, not certificate pinning.

Do not add an exception to recover from an HTTP backend or media URL. Repair the
producer or origin. If a future product requirement genuinely cannot use HTTPS,
it needs a separately reviewed, narrowly scoped design, security review, App
Review justification, and an update to these executable validators before code
is merged.

## Executable validation

Run the source validator and its adversarial fixtures with:

```bash
make validate-ios-transport-security
make test-ios-transport-security
```

`scripts/validate-ios-transport-security.sh` parses the plist rather than
searching text. Its fixtures prove that each broad exception, domain exceptions,
HTTP/credentialed Supabase origins, and unresolved archived build settings fail
closed.

`PinnedNetworkTransportTests` independently verifies that server-trust
challenges use platform validation, concurrent single-session creation, and the
Debug replacement seam plus bounded no-cache dispatch and cancellation of a
non-completing request at its wall-clock deadline.
`CoreNetworkIntegrationArchitectureTests` keeps session construction and the TLS
delegate in their reviewed owner, rejects build-specific trust branches and
embedded certificate hashes, and locks scan admission to its exact no-retry
bridge. These Swift tests do not replace the plist/archive validators, and those
validators do not prove that a Release build can reach the backend.

The same check is part of `make test-ios-ci-tooling`, the generated-project
guardrail workflow, `scripts/validate-ios-archive.sh`, and
`scripts/validate-ios-exported-ipa.sh`. The archive and IPA validators inspect
the final main-app `Info.plist`, because a safe source plist is not evidence
that the built product retained the same configuration.

## Release evidence

The exact-SHA **iOS Build and Test** archive evidence must contain:

```json
{
  "transport_security": "ats-default"
}
```

Before TestFlight or App Store promotion, the release owner must also verify
that every configured production origin is HTTPS and that the signed Organizer
archive passes the same archive validator. The exact candidate must pass the
transport and architecture suites. The release owner must also confirm that a
build with Release settings completes a request to the production backend. Any
ATS exception, HTTP production origin, or failed platform trust is a release
blocker.

## Regression coverage

The Swift tests cover HTTPS acceptance; rejection of HTTP, non-network schemes,
embedded credentials, and missing hosts; local-file compatibility; invalid
Supabase configuration; and rejection before the image loader dispatches an HTTP
request. The focused transport suite additionally covers the shared
platform-trust decision. The shell fixtures independently prove source-,
archive-, and exported-IPA enforcement.
