import Foundation
import os
import SwiftData
import Testing
@testable import Merian

@MainActor
struct SharedMediaNativePhotoTransferReadbackSupport {
    typealias Store = SharedMediaNativeAppMetadataTests.Store
    typealias Allocation = SharedMediaNativePhotoAllocation
    typealias Mapping = SharedMediaNativePhotoRoleMapping
    typealias Prepared = SharedMediaNativeReceivingIntent.Prepared

    struct ReservedTransferFixture {
        let store: Store
        let owner: SharedMediaNativeOriginalOwner
        let prepared: Prepared
        let allocation: Allocation
    }

    func fixture(_ role: Mapping.Role = .source, boundBackend: Bool = false,
                 createdAtMilliseconds: Int64 = 1, receiptClock: (@MainActor @Sendable () -> Int64)? = nil) async throws -> ReservedTransferFixture {
        let (h, owner, p) = try await SharedMediaNativePhotoAllocationSupport().fixture()
        do {
            let allocation = try await owner.allocateAppPhotoRoles(p, backendBinding: boundBackend, authorizeCreate: { p, _ in
                .init(recipient: try #require(p.photoAdmission).expectedProcessorPermission, validate: {})
            }) { request, validate, settle in
                try validate(); try settle()
                let entries = try Mapping.references(request.allocation.claim).enumerated().map { index, reference in
                    Mapping.Entry(photoOrdinal: index / 3, role: Mapping.Role.allCases[index % 3], referenceID: reference, objectID: UUID())
                }
                let created = receiptClock?() ?? createdAtMilliseconds
                return .allocated(.init(receipt: .init(assignmentDigest: String(repeating: "a", count: 64),
                    createdAtMilliseconds: created, expiresAtMilliseconds: created + 1_800_000), entries: entries,
                    backendBinding: boundBackend ? InitialPhotoUploadTicketTests().binding() : nil))
            }
            let entry = try #require(allocation.roleMapping?.entries.first { $0.role == role })
            return .init(store: h, owner: owner, prepared: p,
                allocation: try await owner.reserveAppPhotoTransfer(p, selection: entry))
        } catch {
            _ = await owner.invalidateAndAwaitForAccountTransition(); throw error
        }
    }
    private func row(_ h: Store) throws -> SharedMediaNativeReceivingIntentGraph.Row {
        let id = h.packageID
        return .init(try SharedMediaNativePairPlanGraph.one(h.context(),
            FetchDescriptor<SharedMediaReceivingIntentRecord>(predicate: #Predicate { $0.id == id })))
    }
}
