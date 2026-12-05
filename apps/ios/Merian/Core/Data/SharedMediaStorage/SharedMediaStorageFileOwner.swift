import Darwin
import Foundation

/// Explicit private authority root, separate from every observed media root.
/// L1 owns its exclusive fixture lifetime, not the lifetime of legacy producers.
@MainActor
final class SharedMediaStorageFileOwner {
    private let admissionFence: SharedMediaStoreReadFence
    private let root: URL
    private let sources: [String: URL]
    private var descriptor: Int32
    private let storeURL: URL
    private let storeDescriptor: Int32
    private let storeIdentity: String
    private let storeDirectoryURL: URL
    private let storeDirectoryDescriptor: Int32
    private let storeDirectoryIdentity: String
    let identity: String
    private let nativeBootstrap: SharedMediaNativeBootstrapFiles?

    init(root: URL, storeURL: URL, sources: [String: URL], requireExistingFence: Bool = false, bootstrap: SharedMediaNativeBootstrapAuthority? = nil,
         discovery: SharedMediaNativeBootstrapDiscovery? = nil) throws {
        self.root = root
        self.sources = sources
        func contains(_ directory: URL, _ item: URL) -> Bool {
            let prefix = directory.standardizedFileURL.pathComponents
            return item.standardizedFileURL.pathComponents.starts(with: prefix)
        }
        guard !contains(root, storeURL), sources.values.allSatisfy({
            !contains($0, root) && !contains(root, $0) && !contains($0, storeURL)
        }) else { throw SharedMediaStorageFailure.invalid }
        let registered = Array(sources.values)
        for index in registered.indices {
            for other in registered.indices where other > index {
                guard !contains(registered[index], registered[other]),
                      !contains(registered[other], registered[index]) else { throw SharedMediaStorageFailure.invalid }
            }
        }
        self.storeURL = storeURL
        let handoff: SharedMediaNativeBootstrapHandoff?
        if let discovery {
            guard let bootstrap else { throw SharedMediaStorageFailure.invalid }
            handoff = try discovery.consume(authority: bootstrap, storeURL: storeURL)
        } else { handoff = nil }
        admissionFence = try handoff?.fence ?? SharedMediaStoreReadFence(store: storeURL, access: .sharedWriter, requireExisting: requireExistingFence)
        storeDirectoryURL = storeURL.deletingLastPathComponent()
        let parent = try Self.openDirectory(storeDirectoryURL)
        var retainedParent = false
        defer { if !retainedParent { Darwin.close(parent) } }
        // Core Data owns the SQLite file locks. Our separate directory lock
        // serializes repository lifetimes without competing with SQLite.
        guard flock(parent, LOCK_EX | LOCK_NB) == 0 else { throw SharedMediaStorageFailure.busy }
        var parentInfo = stat()
        guard fstat(parent, &parentInfo) == 0 else { throw SharedMediaStorageFailure.unavailable }
        let storeFD = openat(parent, storeURL.lastPathComponent, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard storeFD >= 0 else { throw SharedMediaStorageFailure.unavailable }
        var retained = false
        defer { if !retained { Darwin.close(storeFD) } }
        var storeInfo = stat()
        guard fstat(storeFD, &storeInfo) == 0, storeInfo.st_mode & S_IFMT == S_IFREG,
              storeInfo.st_nlink == 1 else { throw SharedMediaStorageFailure.conflict }
        if let handoff {
            guard Self.identity(storeInfo) == handoff.storeFileIdentity else { throw SharedMediaStorageFailure.conflict }
        }
        let bootstrapFiles: SharedMediaNativeBootstrapFiles?
        if let bootstrap {
            guard requireExistingFence == bootstrap.existingOnly, root == bootstrap.parent.appendingPathComponent("authority", isDirectory: true),
                  sources[SharedMediaPhotoLedger.namespace] == bootstrap.parent.appendingPathComponent("photo", isDirectory: true),
                  sources[SharedMediaInboxFiles.namespace] == bootstrap.parent.appendingPathComponent("inbox", isDirectory: true),
                  sources.count == 2, bootstrap.parent != storeDirectoryURL else { throw SharedMediaStorageFailure.invalid }
            bootstrapFiles = try SharedMediaNativeBootstrapFiles(authority: bootstrap, storeParentIdentity: Self.identity(parentInfo), handoff: handoff)
        } else { bootstrapFiles = nil }
        nativeBootstrap = bootstrapFiles
        let fd: Int32
        if let bootstrapFiles { fd = try bootstrapFiles.take("authority").consume(at: root).root } else { fd = try Self.openDirectory(root) }
        guard flock(fd, LOCK_EX | LOCK_NB) == 0 else {
            Darwin.close(fd); throw SharedMediaStorageFailure.busy
        }
        var info = stat()
        guard fstat(fd, &info) == 0 else {
            Darwin.close(fd); throw SharedMediaStorageFailure.unavailable
        }
        descriptor = fd
        identity = Self.identity(info)
        storeDescriptor = storeFD
        storeIdentity = Self.identity(storeInfo)
        storeDirectoryDescriptor = parent
        storeDirectoryIdentity = Self.identity(parentInfo)
        retainedParent = true
        retained = true
    }

    deinit {
        Darwin.close(descriptor)
        Darwin.close(storeDescriptor)
        Darwin.close(storeDirectoryDescriptor)
    }

    func check() throws {
        try nativeBootstrap?.check()
        let measurement = nativeBootstrap?.inspectionMeasurement ?? SharedMediaNativeInspectionMeasurement()
        try measurement.measure(.fileOwnerIdentity) { try checkFileIdentity() }
    }
    /// Audit database reads only; this does not authorize media or control use.
    func checkAuditReadIdentity() throws { try checkFileIdentity() }
    private func checkFileIdentity() throws {
        do { try admissionFence.check() } catch { throw SharedMediaStorageFailure.conflict }
        let namedParentFD = try Self.openDirectory(storeDirectoryURL)
        defer { Darwin.close(namedParentFD) }
        var heldParent = stat(), namedParent = stat()
        guard fstat(storeDirectoryDescriptor, &heldParent) == 0, fstat(namedParentFD, &namedParent) == 0,
              Self.identity(heldParent) == storeDirectoryIdentity,
              Self.identity(namedParent) == storeDirectoryIdentity else { throw SharedMediaStorageFailure.conflict }
        var heldStore = stat(), namedStore = stat()
        guard fstat(storeDescriptor, &heldStore) == 0, lstat(storeURL.path, &namedStore) == 0,
              namedStore.st_mode & S_IFMT == S_IFREG, namedStore.st_nlink == 1,
              Self.identity(heldStore) == storeIdentity, Self.identity(namedStore) == storeIdentity else {
            throw SharedMediaStorageFailure.conflict
        }
        var held = stat(), named = stat()
        guard descriptor >= 0, fstat(descriptor, &held) == 0,
              lstat(root.path, &named) == 0, named.st_mode & S_IFMT == S_IFDIR,
              Self.identity(held) == identity, held.st_dev == named.st_dev, held.st_ino == named.st_ino else {
            throw SharedMediaStorageFailure.conflict
        }
    }

    func bootstrapProfile() throws -> SharedMediaNativeAppProfile {
        guard let value = nativeBootstrap?.profile else { throw SharedMediaStorageFailure.closed }; return value
    }
    var captureRootNeedsRecovery: Bool { nativeBootstrap?.captureRootNeedsRecovery ?? false }
    func recoverCaptureRoot(authority: SharedMediaNativeBootstrapAuthority) throws {
        guard let nativeBootstrap else { throw SharedMediaStorageFailure.closed }
        try checkFileIdentity()
        try nativeBootstrap.recoverCaptureRoot(authority: authority)
        try check()
    }
    func bootstrapRoot(_ name: String) throws -> SharedMediaNativeLockedRoot {
        guard let nativeBootstrap else { throw SharedMediaStorageFailure.closed }; return try nativeBootstrap.take(name)
    }

    func withCaptureArtifactFiles<T>(authority: SharedMediaNativeBootstrapAuthority,
                                     body: (SharedMediaCaptureArtifactFiles) async throws -> T) async throws -> T {
        guard let nativeBootstrap else { throw SharedMediaStorageFailure.closed }
        try checkFileIdentity()
        let result = try await nativeBootstrap.withCaptureArtifactFiles(authority: authority, body: body)
        try check()
        return result
    }

    func requireEmpty() throws {
        try check()
        guard try FileManager.default.contentsOfDirectory(atPath: root.path).isEmpty else {
            throw SharedMediaStorageFailure.conflict
        }
        try check()
    }

    /// Create-only authority metadata survives a lost/replaced database. Never
    /// clear this marker on errors: unresolved initialization must fail closed.
    func bindStore(_ binding: Data, initializing: Bool) throws {
        try check()
        try requireStoreBinding(binding, initializing: initializing)
        try check()
    }

    func revalidateStoreBinding(_ binding: Data, insideCaptureBorrow: Bool) throws {
        guard insideCaptureBorrow else { return try bindStore(binding, initializing: false) }
        guard let nativeBootstrap else { throw SharedMediaStorageFailure.closed }
        func checkpoint() throws {
            try nativeBootstrap.revalidateBorrowedCaptureControls()
            try checkFileIdentity()
        }
        try checkpoint()
        try requireStoreBinding(binding, initializing: false)
        try checkpoint()
    }

    private func requireStoreBinding(_ binding: Data, initializing: Bool) throws {
        guard binding.count <= 512 else { throw SharedMediaStorageFailure.invalid }
        let name = "com.merian.shared-media-store-v1"
        let size = fgetxattr(descriptor, name, nil, 0, 0, 0)
        if size >= 0 {
            guard !initializing, size == binding.count else { throw SharedMediaStorageFailure.conflict }
            var bytes = [UInt8](repeating: 0, count: size)
            let count = bytes.withUnsafeMutableBytes { fgetxattr(descriptor, name, $0.baseAddress, size, 0, 0) }
            guard count == size, Data(bytes) == binding else { throw SharedMediaStorageFailure.conflict }
        } else {
            guard errno == ENOATTR, initializing else { throw SharedMediaStorageFailure.conflict }
            let result = binding.withUnsafeBytes { fsetxattr(descriptor, name, $0.baseAddress, binding.count, 0, XATTR_CREATE) }
            guard result == 0, fsync(descriptor) == 0 else { throw SharedMediaStorageFailure.unavailable }
        }
    }

    func availableBytes() throws -> Int64 {
        try check()
        var info = statfs()
        guard fstatfs(descriptor, &info) == 0, info.f_bsize > 0 else { throw SharedMediaStorageFailure.unavailable }
        let (bytes, overflow) = UInt64(info.f_bavail).multipliedReportingOverflow(by: UInt64(info.f_bsize))
        guard !overflow, bytes <= UInt64(Int64.max) else { throw SharedMediaStorageFailure.invalid }
        return Int64(bytes)
    }

    func observe(id: UUID, namespace: String, token: String) throws -> SharedMediaStorageObservation {
        try check()
        guard let sourceRoot = sources[namespace] else { throw SharedMediaStorageFailure.invalid }
        return try Self.observe(id: id, namespace: namespace, token: token, sourceRoot: sourceRoot)
    }

    /// Stat only; no decoding, copying, hashing, adoption or removal.
    /// The caller registers a concrete source directory, never arbitrary tmp traversal.
    private static func observe(id: UUID, namespace: String, token: String, sourceRoot: URL) throws -> SharedMediaStorageObservation {
        try SharedMediaStoragePolicy.token(namespace)
        try SharedMediaStoragePolicy.token(token)
        let rootFD = try openDirectory(sourceRoot)
        defer { Darwin.close(rootFD) }
        let fd = openat(rootFD, token, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
        guard fd >= 0 else { throw SharedMediaStorageFailure.unavailable }
        defer { Darwin.close(fd) }
        var before = stat(), after = stat(), named = stat(), heldRoot = stat(), namedRoot = stat()
        guard fstat(fd, &before) == 0, before.st_mode & S_IFMT == S_IFREG,
              before.st_nlink == 1, before.st_size >= 0,
              fstatat(rootFD, token, &named, AT_SYMLINK_NOFOLLOW) == 0,
              fstat(fd, &after) == 0, before.st_dev == named.st_dev, before.st_ino == named.st_ino,
              before.st_size == named.st_size, before.st_size == after.st_size,
              before.st_mtimespec.tv_sec == after.st_mtimespec.tv_sec,
              before.st_mtimespec.tv_nsec == after.st_mtimespec.tv_nsec,
              before.st_ctimespec.tv_sec == after.st_ctimespec.tv_sec,
              before.st_ctimespec.tv_nsec == after.st_ctimespec.tv_nsec,
              fstat(rootFD, &heldRoot) == 0, lstat(sourceRoot.path, &namedRoot) == 0,
              namedRoot.st_mode & S_IFMT == S_IFDIR,
              heldRoot.st_dev == namedRoot.st_dev, heldRoot.st_ino == namedRoot.st_ino else {
            throw SharedMediaStorageFailure.conflict
        }
        return SharedMediaStorageObservation(id: id, namespace: namespace, token: token,
            bytes: Int64(before.st_size), physicalIdentity: "\(identity(before)):\(before.st_mtimespec.tv_sec):\(before.st_mtimespec.tv_nsec):\(before.st_ctimespec.tv_sec):\(before.st_ctimespec.tv_nsec)")
    }

    static func directoryIdentity(_ root: URL, measurement: SharedMediaNativeInspectionMeasurement? = nil) throws -> String {
        let fd = try openDirectory(root, measurement: measurement)
        defer { Darwin.close(fd) }
        var info = stat()
        guard fstat(fd, &info) == 0 else { throw SharedMediaStorageFailure.unavailable }
        return identity(info)
    }

    private static func identity(_ value: stat) -> String { "\(value.st_dev):\(value.st_ino)" }

    nonisolated static func openDirectory(_ url: URL) throws -> Int32 {
        try validateDirectoryURL(url)
        return try openValidatedDirectory(url)
    }

    static func openDirectory(_ url: URL, measurement: SharedMediaNativeInspectionMeasurement?) throws -> Int32 {
        let measurement = measurement ?? SharedMediaNativeInspectionMeasurement()
        try measurement.measure(.directoryLexicalValidation) {
            try validateDirectoryURL(url)
        }
        return try measurement.measure(.directoryDescriptorWalk) {
            try openValidatedDirectory(url)
        }
    }

    nonisolated private static func validateDirectoryURL(_ url: URL) throws {
        guard url.isFileURL, url.path.hasPrefix("/"), !url.pathComponents.contains("..") else {
            throw SharedMediaStorageFailure.invalid
        }
    }

    nonisolated private static func openValidatedDirectory(_ url: URL) throws -> Int32 {
        // The sandbox grants access to the container, not read access to
        // every system ancestor. Let the kernel resolve the full path while
        // still refusing symlinks at ANY component of the physical spelling.
        let path = try directoryOpenPath(url.path)
        let fd = Darwin.open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW_ANY | O_CLOEXEC)
        guard fd >= 0 else {
            let code = errno
            SharedMediaOpeningDiagnostics.filesystemFailure(.directoryOpen, code: code)
            throw SharedMediaStorageFailure.unavailable
        }
        return fd
    }

    nonisolated private static func directoryOpenPath(_ path: String) throws -> String {
        guard path == "/var" || path.hasPrefix("/var/") else { return path }
        var bytes = [CChar](repeating: 0, count: 32)
        let count = readlink("/var", &bytes, bytes.count)
        let target = count > 0
            ? String(bytes: bytes.prefix(count).map { UInt8(bitPattern: $0) }, encoding: .utf8) : nil
        return try directoryPathResolvingSystemVarAlias(path, aliasTarget: target)
    }

    /// Foundation may remove /private after resolving a URL. Expand only the
    /// verified platform alias; never resolve a caller-controlled path component.
    /// Keep this as a String: URL standardization could reintroduce /var.
    nonisolated static func directoryPathResolvingSystemVarAlias(_ path: String, aliasTarget: String?) throws -> String {
        guard path == "/var" || path.hasPrefix("/var/") else { return path }
        guard aliasTarget == "private/var" || aliasTarget == "/private/var" else {
            throw SharedMediaStorageFailure.unavailable
        }
        return "/private" + path
    }
}
