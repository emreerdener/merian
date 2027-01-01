import Foundation
@testable import Merian
import Testing

@Suite(.serialized, .timeLimit(.minutes(1)))
@MainActor
struct NativeMediaSceneLifecycleTests {
    @Test func foregroundWaitsForBorrowersAndCoalescesRenewal() async {
        let lifecycle = NativeMediaSceneLifecycle(), gate = Gate()
        let original = lifecycle.resumeRevision
        var drains = 0, renewals = 0
        let begin = { drains += 1; return Task { await gate.wait(); return true } }
        lifecycle.enterBackground(beginDrain: begin)
        lifecycle.enterBackground(beginDrain: begin)
        #expect(!lifecycle.isReady && !lifecycle.isForeground && drains == 1)
        lifecycle.markForeground()
        let renew: @MainActor (@escaping @MainActor () -> Bool) async -> Bool = { current in
            renewals += 1; return current()
        }
        let first = Task { await lifecycle.enterForeground(renew: renew) }
        let second = Task { await lifecycle.enterForeground(renew: renew) }
        await gate.arrived()
        #expect(!lifecycle.isReady && renewals == 0)
        gate.release()
        #expect(await first.value)
        #expect(await second.value)
        #expect(lifecycle.isReady && lifecycle.resumeRevision != original && renewals == 1)
    }

    @Test func failedDrainNeverRenewsOrClaimsReadiness() async {
        let lifecycle = NativeMediaSceneLifecycle()
        lifecycle.enterBackground { Task { false } }
        lifecycle.markForeground()
        #expect(await lifecycle.enterForeground { _ in Issue.record("Renewed without quiescence"); return true } == false)
        #expect(!lifecycle.isReady)
    }

    @Test(arguments: [false, true]) func foregroundRetriesFailedDrainOnceBeforeRenewing(retrySucceeds: Bool) async {
        let lifecycle = NativeMediaSceneLifecycle()
        var attempts = 0, renewals = 0
        let begin: @MainActor () -> Task<Bool, Never> = {
            attempts += 1
            let success = attempts > 1 && retrySucceeds
            return Task { success }
        }
        lifecycle.enterBackground(beginDrain: begin)
        lifecycle.markForeground()
        let renew: @MainActor (@escaping @MainActor () -> Bool) async -> Bool = { current in
            renewals += 1; return current()
        }
        #expect(!lifecycle.isReady && attempts == 1 && renewals == 0)
        #expect(await lifecycle.enterForeground(retryDrain: begin, renew: renew) == retrySucceeds)
        #expect(lifecycle.isReady == retrySucceeds && attempts == 2 && renewals == (retrySucceeds ? 1 : 0))
    }

    @Test func inPlaceRenewalLeavesASuspendedSceneToTheForegroundPath() async {
        let lifecycle = NativeMediaSceneLifecycle(), original = lifecycle.resumeRevision
        #expect(await lifecycle.renewInPlace { _ in false } == false)
        #expect(await lifecycle.renewInPlace { current in
            lifecycle.enterBackground { Task { true } }
            return !current()
        } == false)
        #expect(await lifecycle.renewInPlace { _ in Issue.record("Renewed a suspended scene"); return true } == false)
        #expect(lifecycle.resumeRevision == original && !lifecycle.isReady)
        lifecycle.markForeground()
        #expect(await lifecycle.enterForeground { $0() })
        let returned = lifecycle.resumeRevision
        #expect(await lifecycle.renewInPlace { $0() })
        #expect(lifecycle.resumeRevision != returned && lifecycle.isReady)
    }

    @Test func backgroundDuringRenewalRejectsLateCompletion() async {
        let lifecycle = NativeMediaSceneLifecycle(), gate = Gate()
        lifecycle.enterBackground { Task { true } }
        lifecycle.markForeground()
        let original = lifecycle.resumeRevision
        let first = Task {
            await lifecycle.enterForeground { current in
                await gate.wait()
                #expect(!current())
                return true // Even a misbehaving late callback cannot reopen.
            }
        }
        await gate.arrived()
        lifecycle.enterBackground { Task { true } }
        gate.release()
        #expect(await first.value == false)
        #expect(!lifecycle.isReady && !lifecycle.isForeground && lifecycle.resumeRevision == original)
        lifecycle.markForeground()
        #expect(await lifecycle.enterForeground { current in current() })
        #expect(lifecycle.isReady)
    }

    @Test func failedRenewalCanRetryWithoutSkippingDrain() async {
        let lifecycle = NativeMediaSceneLifecycle()
        lifecycle.enterBackground { Task { true } }
        lifecycle.markForeground()
        #expect(await lifecycle.enterForeground { _ in false } == false)
        #expect(!lifecycle.isReady)
        #expect(await lifecycle.enterForeground { current in current() })
    }

    @Test func queuedForegroundCannotReopenAfterBackground() async {
        let lifecycle = NativeMediaSceneLifecycle()
        lifecycle.markForeground()
        lifecycle.enterBackground { Task { true } }
        #expect(await lifecycle.enterForeground { _ in
            Issue.record("A stale queued foreground request renewed in background")
            return true
        } == false)
        #expect(!lifecycle.isForeground && !lifecycle.isReady)
    }

    @MainActor private final class Gate {
        private var entered = false, released = false
        private var waiting: CheckedContinuation<Void, Never>?, arrival: CheckedContinuation<Void, Never>?
        func wait() async {
            entered = true; arrival?.resume(); arrival = nil
            if !released { await withCheckedContinuation { waiting = $0 } }
        }
        func arrived() async { if !entered { await withCheckedContinuation { arrival = $0 } } }
        func release() { released = true; waiting?.resume(); waiting = nil }
    }
}
