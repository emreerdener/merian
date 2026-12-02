import Foundation

/// Coalesces hints without losing a request that arrives during the last await
/// of a sweep. A hint grants no execution authority: every pass rereads durable
/// work through its account/lifetime-qualified worker.
@MainActor
final class NativeMediaRecoveryWake {
    private var task: Task<Void, Never>?
    private var taskID: UUID?
    private var pending = false
    var isIdle: Bool { task == nil }

    func request(drain: @escaping @MainActor () async -> Void) {
        pending = true
        guard task == nil else { return }
        let id = UUID(); taskID = id
        task = Task { @MainActor [weak self] in
            guard let self else { return }
            defer { if taskID == id { task = nil; taskID = nil } }
            while taskID == id, pending, !Task.isCancelled {
                pending = false
                await drain()
            }
        }
    }

    /// The retiring lifetime owns joining its workers. A late old completion
    /// cannot clear a successor's task or consume its wake.
    func reset() {
        task?.cancel(); task = nil; taskID = nil; pending = false
    }
}
