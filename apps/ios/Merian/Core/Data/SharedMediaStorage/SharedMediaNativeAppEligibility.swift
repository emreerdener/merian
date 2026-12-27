import Foundation
import SwiftData

/// Read-only format selection, never a file, mutation or account capability.
/// The existing V1 entry remains strict; V2 is always selected explicitly.
@MainActor
enum SharedMediaNativeScopedFormat {
    case existingV1, appV2
    var phase: String { self == .existingV1 ? SharedMediaNativeScopedEligibility.phase : SharedMediaNativeAppProfile.phase }
    var membershipVersion: Int { self == .existingV1 ? 1 : 2 }

    @MainActor func requireProfile(_ inventory: SharedMediaInventoryRecord) throws {
        switch self {
        case .existingV1: try SharedMediaNativeScopedEligibility.requireProfile(inventory)
        case .appV2: _ = try SharedMediaNativeAppEligibility.profile(inventory)
        }
    }
    @MainActor func header(context: ModelContext, scope: SharedMediaNativeScopeIdentity) throws -> SharedMediaInventoryRecord {
        switch self {
        case .existingV1: return try SharedMediaNativeScopedEligibility.header(context: context, scope: scope)
        case .appV2: return try SharedMediaNativeAppEligibility.header(context: context, scope: scope)
        }
    }
}

/// Pure persisted V2 facts. Filesystem journal, marker and held descriptor
/// verification remain mandatory in the sealed repository opener.
@MainActor
enum SharedMediaNativeAppEligibility {
    struct Header: Codable, Equatable, Sendable {
        let inventory: SharedMediaStorageSnapshot
        let bootstrapID: UUID
        let bootstrapGeneration: UUID
        let bootstrapContract: Int
        let bootstrapRevision: Int64
    }

    static func snapshot(context: ModelContext, scope: SharedMediaNativeScopeIdentity) throws -> Header {
        let (row, bootstrap) = try validatedHeader(context: context, scope: scope)
        return snapshot(row, bootstrap)
    }

    /// Cleanup inspection only. Normal eligibility continues requiring ready.
    static func erasureSnapshot(context: ModelContext, scope: SharedMediaNativeScopeIdentity,
                                expected: SharedMediaNativeLibraryErasureState) throws -> Header {
        guard expected.stage == .preparing else { throw SharedMediaStorageFailure.closed }
        let (row, bootstrap) = try validatedHeader(context: context, scope: scope, erasure: expected)
        return snapshot(row, bootstrap)
    }

    private static func snapshot(_ row: SharedMediaInventoryRecord, _ bootstrap: SharedMediaMembershipBootstrapRecord) -> Header {
        return .init(inventory: .init(generation: row.generation, revision: row.revision, phase: row.phaseRaw, cursor: row.cursor),
            bootstrapID: bootstrap.id, bootstrapGeneration: bootstrap.inventoryGeneration,
            bootstrapContract: bootstrap.contractVersion, bootstrapRevision: bootstrap.revision)
    }

    static func profile(_ inventory: SharedMediaInventoryRecord) throws -> SharedMediaNativeAppProfile {
        guard inventory.phaseRaw == SharedMediaNativeAppProfile.phase,
              inventory.cursor.isEmpty else { throw SharedMediaStorageFailure.conflict }
        return try profileAssertion(inventory)
    }

    /// Parses immutable identity only, including during authorized erasure.
    /// This does not assert a ready inventory or grant normal operation access.
    static func profileAssertion(_ inventory: SharedMediaInventoryRecord) throws -> SharedMediaNativeAppProfile {
        guard inventory.modeRaw == SharedMediaNativeAppProfile.mode,
              inventory.revision >= 0 else { throw SharedMediaStorageFailure.conflict }
        let saved = SharedMediaReceiptMemos.Inventory(id: inventory.id, generation: inventory.generation,
            storeIdentity: inventory.storeIdentity, rootIdentity: inventory.rootIdentity)
        return try SharedMediaReceiptMemos.profiles.value(saved.id.uuidString, saved) { try profileAssertion(saved) }
    }

    private static func profileAssertion(_ inventory: SharedMediaReceiptMemos.Inventory) throws -> SharedMediaNativeAppProfile {
        let bytes = Data(inventory.rootIdentity.utf8)
        let fields = try SharedMediaNativeBootstrapCodec.decode([String].self, bytes)
        let format = try SharedMediaNativeAppProfile.PhysicalBindingFormat(bindingFields: fields)
        guard fields[0] == SharedMediaNativeAppProfile.mode,
              let owner = UUID(uuidString: fields[1]), owner.uuidString == fields[1],
              fields[2] == inventory.id.uuidString, fields[3] == inventory.generation.uuidString,
              fields[4] == inventory.storeIdentity, UUID(uuidString: fields[4]) != nil,
              [fields[5], fields[6]].allSatisfy({ $0.count == 64 && $0.utf8.allSatisfy { (48...57).contains($0) || (97...102).contains($0) } }) else {
            throw SharedMediaStorageFailure.conflict
        }
        let value = SharedMediaNativeAppProfile(ownerID: owner, inventoryID: inventory.id, generation: inventory.generation,
            storeIdentity: inventory.storeIdentity, physicalBinding: fields[5], receiptDigest: fields[6], physicalBindingFormat: format)
        guard try value.binding == bytes else { throw SharedMediaStorageFailure.conflict }; return value
    }

    static func storeIdentity(container: ModelContainer) throws -> String {
        guard container.configurations.count == 1, let configuration = container.configurations.first,
              !configuration.isStoredInMemoryOnly, SharedMediaOpeningDiagnostics.cleanContext(container.mainContext.hasChanges) else { throw SharedMediaStorageFailure.conflict }
        return try SharedMediaNativeEligibility.storeIdentity(at: configuration.url)
    }

    static func identity(container: ModelContainer, inventoryID: UUID, ownerID: UUID) throws -> SharedMediaNativeAppProfile {
        let currentStore = try storeIdentity(container: container)
        let context = ModelContext(container); context.autosaveEnabled = false
        let row = try SharedMediaNativePairPlanGraph.one(context, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == inventoryID }))
        let result = try profile(row)
        guard result.ownerID == ownerID, result.storeIdentity == currentStore else { throw SharedMediaStorageFailure.conflict }
        _ = try header(context: context, scope: .init(inventoryID: inventoryID, generation: result.generation,
            ownerID: ownerID, storeIdentity: result.storeIdentity, rootBinding: try result.rootIdentity))
        return result
    }

    static func header(context: ModelContext, scope: SharedMediaNativeScopeIdentity) throws -> SharedMediaInventoryRecord {
        try validatedHeader(context: context, scope: scope).inventory
    }

    // Both projections use the same validated pair within this synchronous call.
    // No model or authority is retained between invocations or across suspension.
    private static func validatedHeader(context: ModelContext, scope: SharedMediaNativeScopeIdentity,
                                        erasure: SharedMediaNativeLibraryErasureState? = nil) throws
        -> (inventory: SharedMediaInventoryRecord, bootstrap: SharedMediaMembershipBootstrapRecord) {
        guard !context.hasChanges else { throw SharedMediaStorageFailure.conflict }
        let id = scope.inventoryID
        let row = try SharedMediaNativePairPlanGraph.one(context, FetchDescriptor<SharedMediaInventoryRecord>(predicate: #Predicate { $0.id == id }))
        let profile: SharedMediaNativeAppProfile
        if let erasure {
            guard try SharedMediaNativeLibraryErasureState.read(row) == erasure else { throw SharedMediaStorageFailure.stale }
            profile = try profileAssertion(row)
        } else { profile = try Self.profile(row) }
        let bootstrap = try SharedMediaNativePairPlanGraph.one(context, FetchDescriptor<SharedMediaMembershipBootstrapRecord>(predicate: #Predicate { $0.id == id }))
        guard profile.ownerID == scope.ownerID, row.generation == scope.generation,
              row.storeIdentity == scope.storeIdentity, row.rootIdentity == scope.rootBinding,
              bootstrap.inventoryGeneration == scope.generation, bootstrap.contractVersion == 2,
              bootstrap.revision >= 0 else { throw SharedMediaStorageFailure.conflict }
        return (row, bootstrap)
    }
}
