import Foundation
@testable import Merian
import XCTest

@MainActor
final class AccountDeletionCoordinatorTests: XCTestCase {
    func testFreshIntakeStopsWhenPreparationOrCommitContextChanges() async throws {
        for duringPreparation in [true, false] {
            for change in ["marker", "operation", "proof", "library"] {
                let harness = AccountDeletionCoordinatorHarness()
                let secure = AccountDeletionSecureStoreStub()
                let store = secure.makeCapabilityStore()
                let mutate: @MainActor () -> Void = {
                    if change == "library" { harness.libraryContextIsCurrent = false }
                    else if change == "marker" { harness.recoveryState = .capabilityLookupPending }
                    else if change == "operation", let state = harness.recoveryState { harness.cleanupMarker = .init(phase: state, operationID: UUID()) }
                    else { secure.values[KeychainKeys.accountDeletionRecoveryCapability] = Data(repeating: 9, count: 32) }
                }
                do {
                    _ = try await AccountDeletionCoordinator(dependencies: harness.makeDependencies()).deleteCurrentAccount(
                        prepareDeletionV2: { _, _, _ in
                            await Task.yield()
                            if duringPreparation { mutate() }
                            return self.preparationReceipt
                        },
                        commitDeletionV2: { _, _ in
                            XCTAssertFalse(duringPreparation)
                            await Task.yield(); mutate()
                            return self.acceptedReceipt(protocolVersion: 2)
                        },
                        recoverDeletionV2: { _ in XCTFail("Stale context cannot start recovery"); return self.acceptedReceipt(protocolVersion: 2) },
                        requestDeletion: { _, _ in XCTFail("Unexpected v1"); return self.acceptedReceipt(protocolVersion: 1) },
                        acknowledgeDeletion: { _ in XCTFail("Unexpected acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 1) },
                        acknowledgeDeletionV2: { _ in XCTFail("Unexpected acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 2) },
                        recoveryCapabilityStore: store, recordManualProviderRevocation: {},
                        purgeLocalData: { _ in XCTFail("Stale intake cannot purge"); return true }
                    )
                    XCTFail("Stale intake must fail")
                } catch {
                    XCTAssertTrue(error is SupabaseAuthTransitionError)
                }
                XCTAssertTrue(secure.removals.isEmpty)
                XCTAssertFalse(harness.events.contains("sign-out"))
                XCTAssertFalse(harness.events.contains("record-cleanup"))
                XCTAssertNotNil(try store.loadExistingIfPresent())
            }
        }
    }

    func testLostConnectionBeforeCommitCancelsWithoutLockingTheAccount() async throws {
        let harness = AccountDeletionCoordinatorHarness()
        let secure = AccountDeletionSecureStoreStub()
        let store = secure.makeCapabilityStore()
        do {
            _ = try await deleteFailing(harness: harness, store: store, duringCommit: false)
            XCTFail("The lost connection must be reported")
        } catch { XCTAssertEqual((error as? URLError)?.code, .notConnectedToInternet) }
        XCTAssertNil(harness.recoveryState)
        XCTAssertNil(try store.loadExistingIfPresent())
        XCTAssertFalse(harness.events.contains("sign-out"))
        XCTAssertEqual(harness.currentCachedIdentity, harness.sourceIdentity)
    }

    func testLostConnectionDuringCommitKeepsTheRecoveryBarrier() async throws {
        let harness = AccountDeletionCoordinatorHarness()
        let secure = AccountDeletionSecureStoreStub()
        let store = secure.makeCapabilityStore()
        do {
            _ = try await deleteFailing(harness: harness, store: store, duringCommit: true)
            XCTFail("The lost connection must be reported")
        } catch { XCTAssertEqual((error as? URLError)?.code, .notConnectedToInternet) }
        XCTAssertEqual(harness.recoveryState, .capabilityIntakePending)
        XCTAssertNotNil(try store.loadExistingIfPresent())
        XCTAssertTrue(secure.removals.isEmpty)
        XCTAssertFalse(harness.events.contains("sign-out"))
    }

    private func deleteFailing(harness: AccountDeletionCoordinatorHarness,
                               store: AccountDeletionRecoveryCapabilityStore,
                               duringCommit: Bool) async throws -> AccountDeletionReceipt {
        try await AccountDeletionCoordinator(dependencies: harness.makeDependencies()).deleteCurrentAccount(
            prepareDeletionV2: { _, _, _ in
                guard duringCommit else { throw URLError(.notConnectedToInternet) }
                return self.preparationReceipt
            },
            commitDeletionV2: { _, _ in
                XCTAssertTrue(duringCommit)
                throw URLError(.notConnectedToInternet)
            },
            recoverDeletionV2: { _ in XCTFail("Unexpected recovery"); return self.acceptedReceipt(protocolVersion: 2) },
            requestDeletion: { _, _ in XCTFail("Unexpected v1"); return self.acceptedReceipt(protocolVersion: 1) },
            acknowledgeDeletion: { _ in XCTFail("Unexpected acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 1) },
            acknowledgeDeletionV2: { _ in XCTFail("Unexpected acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 2) },
            recoveryCapabilityStore: store, recordManualProviderRevocation: {},
            purgeLocalData: { _ in XCTFail("Nothing may be purged"); return true }
        )
    }

    func testFreshAcceptedDeletionDoesNotPurgeAfterSignOutLosesCleanupContext() async throws {
        for changeMarker in [true, false] {
            let harness = AccountDeletionCoordinatorHarness()
            let store = AccountDeletionSecureStoreStub().makeCapabilityStore()
            harness.duringSignOut = {
                await Task.yield()
                if changeMarker { harness.recoveryState = .capabilityIntakePending }
                else { harness.sessionMatchesTransition = false }
            }
            let result = try await AccountDeletionCoordinator(dependencies: harness.makeDependencies())
                .deleteCurrentAccount(
                    prepareDeletionV2: { _, _, _ in
                        AccountDeletionPreparationReceipt(success: true, status: .prepared,
                            protocolVersion: 2, recoveryCapabilityExpiresAt: "2026-09-15T00:00:00Z")
                    },
                    commitDeletionV2: { _, _ in self.acceptedReceipt(protocolVersion: 2) },
                    recoverDeletionV2: { _ in XCTFail("Unexpected recovery"); return self.acceptedReceipt(protocolVersion: 2) },
                    requestDeletion: { _, _ in XCTFail("Unexpected v1 intake"); return self.acceptedReceipt(protocolVersion: 1) },
                    acknowledgeDeletion: { _ in XCTFail("Unexpected v1 acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 1) },
                    acknowledgeDeletionV2: { _ in XCTFail("Lost context must stop acknowledgement"); return self.acknowledgedReceipt(protocolVersion: 2) },
                    recoveryCapabilityStore: store,
                    recordManualProviderRevocation: {},
                    purgeLocalData: { _ in XCTFail("Lost context must stop purge"); return true }
                )
            XCTAssertEqual(result, acceptedReceipt(protocolVersion: 2))
            XCTAssertNotNil(try store.loadExistingIfPresent())
            XCTAssertEqual(harness.recoveryState, changeMarker ? .capabilityIntakePending : .capabilityCleanupPending)
            XCTAssertTrue(harness.events.contains("diagnose-cleanup"))
            XCTAssertFalse(harness.events.contains("resolve"))
        }
    }

    func testFreshV2DeletionSequencesLiveEffectsAndRetiresProofLast() async throws {
        let harness = AccountDeletionCoordinatorHarness()
        let secureStore = AccountDeletionSecureStoreStub()
        let capabilityStore = secureStore.makeCapabilityStore()
        var recoveryCapability: String?
        var acknowledgementCapability: String?
        var cleanupOperationID: UUID?

        let receipt = acceptedReceipt(protocolVersion: 2)
        let result = try await AccountDeletionCoordinator(
            dependencies: harness.makeDependencies()
        ).deleteCurrentAccount(
            prepareDeletionV2: { _, recovery, acknowledgement in
                harness.events.append("prepare-v2")
                recoveryCapability = recovery
                acknowledgementCapability = acknowledgement
                return AccountDeletionPreparationReceipt(
                    success: true,
                    status: .prepared,
                    protocolVersion: 2,
                    recoveryCapabilityExpiresAt: "2026-09-15T00:00:00Z"
                )
            },
            commitDeletionV2: { _, recovery in
                harness.events.append("commit-v2")
                cleanupOperationID = harness.cleanupMarker?.operationID
                XCTAssertNotNil(cleanupOperationID)
                XCTAssertEqual(recovery, recoveryCapability)
                return receipt
            },
            recoverDeletionV2: { _ in
                XCTFail("Fresh accepted intake must not enter recovery")
                return receipt
            },
            requestDeletion: { _, _ in
                XCTFail("A v2 proof must not use the legacy intake")
                return receipt
            },
            acknowledgeDeletion: { _ in
                XCTFail("A v2 proof must not use legacy acknowledgement")
                return self.acknowledgedReceipt(protocolVersion: 1)
            },
            acknowledgeDeletionV2: { acknowledgement in
                harness.events.append("acknowledge-v2")
                XCTAssertEqual(acknowledgement, acknowledgementCapability)
                return self.acknowledgedReceipt(protocolVersion: 2)
            },
            recoveryCapabilityStore: capabilityStore,
            recordManualProviderRevocation: {
                harness.events.append("record-manual-revocation")
            },
            purgeLocalData: { scope in
                XCTAssertTrue(scope.isCurrent)
                XCTAssertEqual(scope.cleanupOperationID, cleanupOperationID)
                XCTAssertEqual(scope.expectedMarker?.phase, .capabilityCleanupPending)
                harness.events.append("purge")
                return true
            }
        )

        XCTAssertEqual(result, receipt)
        XCTAssertEqual(recoveryCapability?.count, 43)
        XCTAssertEqual(acknowledgementCapability?.count, 43)
        XCTAssertNotEqual(recoveryCapability, acknowledgementCapability)
        XCTAssertNil(harness.recoveryState)
        XCTAssertEqual(
            secureStore.removals,
            [KeychainKeys.accountDeletionRecoveryCapability]
        )
        XCTAssertEqual(
            harness.events,
            [
                "begin-account-deletion",
                "phase-deletingAccount",
                "verify-session",
                "record-capability-preparation",
                "prepare-v2",
                "record-capability-prepared",
                "record-intake",
                "commit-v2",
                "phase-finalizing",
                "record-cleanup",
                "record-manual-revocation",
                "sign-out",
                "purge",
                "acknowledge-v2",
                "record-capability-retirement",
                "resolve",
                "finish"
            ]
        )
    }

    func testFreshDeletionRejectsPendingPurchaseBeforeTransition() async {
        let harness = AccountDeletionCoordinatorHarness()
        harness.hasPendingPurchaseIdentityHandoff = true

        do {
            _ = try await invokeWithoutNetwork(harness: harness)
            XCTFail("A pending purchase handoff must fence deletion")
        } catch SupabaseAuthTransitionError.signOutPurchaseContinuityPending {
            XCTAssertTrue(harness.events.isEmpty)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    func testFreshDeletionRejectsPreflightCancellationBeforeTransition() async {
        let harness = AccountDeletionCoordinatorHarness()

        let error = await Task { @MainActor in
            withUnsafeCurrentTask { $0?.cancel() }
            do {
                _ = try await self.invokeWithoutNetwork(harness: harness)
                return nil as Error?
            } catch {
                return error
            }
        }.value

        XCTAssertTrue(error is CancellationError)
        XCTAssertTrue(harness.events.isEmpty)
        XCTAssertNil(harness.recoveryState)
    }

    func testFreshDeletionRejectsExistingRecoveryBeforeTransition() async {
        let harness = AccountDeletionCoordinatorHarness()
        harness.recoveryState = .capabilityCleanupPending

        do {
            _ = try await invokeWithoutNetwork(harness: harness)
            XCTFail("An existing recovery marker must fence fresh deletion")
        } catch SupabaseAuthTransitionError.accountDeletionRecoveryPending {
            XCTAssertTrue(harness.events.isEmpty)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    private func invokeWithoutNetwork(
        harness: AccountDeletionCoordinatorHarness
    ) async throws -> AccountDeletionReceipt {
        try await AccountDeletionCoordinator(
            dependencies: harness.makeDependencies()
        ).deleteCurrentAccount(
            prepareDeletionV2: { _, _, _ in
                XCTFail("Network work must remain fenced")
                return self.preparationReceipt
            },
            commitDeletionV2: { _, _ in
                XCTFail("Network work must remain fenced")
                return self.acceptedReceipt(protocolVersion: 2)
            },
            recoverDeletionV2: { _ in
                XCTFail("Network work must remain fenced")
                return self.acceptedReceipt(protocolVersion: 2)
            },
            requestDeletion: { _, _ in
                XCTFail("Network work must remain fenced")
                return self.acceptedReceipt(protocolVersion: 1)
            },
            acknowledgeDeletion: { _ in
                XCTFail("Network work must remain fenced")
                return self.acknowledgedReceipt(protocolVersion: 1)
            },
            acknowledgeDeletionV2: { _ in
                XCTFail("Network work must remain fenced")
                return self.acknowledgedReceipt(protocolVersion: 2)
            },
            recoveryCapabilityStore:
                AccountDeletionSecureStoreStub().makeCapabilityStore(),
            recordManualProviderRevocation: {
                XCTFail("Local work must remain fenced")
            },
            purgeLocalData: { _ in
                XCTFail("Local work must remain fenced")
                return false
            }
        )
    }

    private var preparationReceipt: AccountDeletionPreparationReceipt {
        AccountDeletionPreparationReceipt(
            success: true,
            status: .prepared,
            protocolVersion: 2,
            recoveryCapabilityExpiresAt: "2026-09-15T00:00:00Z"
        )
    }

    private func acceptedReceipt(protocolVersion: Int)
        -> AccountDeletionReceipt {
        AccountDeletionReceipt(
            success: true,
            status: .pending,
            manualProviderRevocationRequired: true,
            protocolVersion: protocolVersion
        )
    }

    private func acknowledgedReceipt(protocolVersion: Int)
        -> AccountDeletionReceipt {
        AccountDeletionReceipt(
            success: true,
            status: .completed,
            manualProviderRevocationRequired: false,
            recoveryAcknowledged: true,
            protocolVersion: protocolVersion
        )
    }
}
