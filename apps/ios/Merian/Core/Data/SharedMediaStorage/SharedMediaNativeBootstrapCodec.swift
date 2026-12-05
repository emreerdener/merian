import CryptoKit
import Darwin
import Foundation

/// Fixed-shape control metadata. These bytes are not a media-package reservation.
enum SharedMediaNativeBootstrapCodec {
    struct ParentCreation: Codable, Equatable, Sendable {
        let version: Int
        let store: String, storeParent: String, parent: String
    }
    static let parentName = "MerianNativeMedia"
    static let parentReceiptName = "parent-created-v1.json"
    static func validateParent(_ bytes: Data?, store: String, storeParent: String, parent: String) throws {
        guard let bytes else { return }
        let receipt = try decode(ParentCreation.self, bytes)
        guard receipt.version == 1, receipt.store == store, receipt.storeParent == storeParent,
              receipt.parent == parent else { throw SharedMediaStorageFailure.conflict }
    }
    static func allowedNames(parentReceipt: Data?) -> Set<String> {
        parentReceipt == nil ? controlNames : controlNames.union([parentReceiptName])
    }
    struct Intent: Codable, Equatable, Sendable {
        let version: Int
        let ownerID: UUID, inventoryID: UUID, generation: UUID, operationID: UUID, nonce: UUID
        let store: String, parent: String, storeParent: String
        let names: [String]
    }
    struct Progress: Codable, Equatable, Sendable {
        let version: Int
        let intentDigest: String, name: String, identity: String, parentIdentity: String
    }
    struct Final: Codable, Equatable, Sendable {
        let version: Int
        let intentDigest: String
        let identities: [String]
        let progressDigests: [String]
    }
    static let names = ["authority", "photo", "photo/PhotoPreparation", "inbox", "inbox/InboxSources"]
    static let intentName = "bootstrap-intent-v2.json", finalName = "bootstrap-final-v2.json"
    static let progressNames = (0..<5).map { "bootstrap-root-\($0)-v2.json" }
    static var controlNames: Set<String> { Set(["authority", "photo", "inbox", intentName, finalName] + progressNames) }
    static func encode<T: Encodable>(_ value: T) throws -> Data {
        let encoder = JSONEncoder(); encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        return try encoder.encode(value)
    }
    static func decode<T: Codable>(_ type: T.Type, _ bytes: Data) throws -> T {
        guard bytes.count <= PhotoPreparationPolicy.metadata else { throw SharedMediaStorageFailure.invalid }
        let value = try JSONDecoder().decode(type, from: bytes)
        guard try encode(value) == bytes else { throw SharedMediaStorageFailure.conflict }; return value
    }
    static func digest(_ bytes: Data) -> String { SHA256.hash(data: bytes).map { String(format: "%02x", $0) }.joined() }
    static func identity(_ value: String) -> Bool {
        let parts = value.split(separator: ":", omittingEmptySubsequences: false)
        return parts.count == 2 && parts.allSatisfy { part in
            guard let value = UInt64(part) else { return false }; return String(value) == part
        }
    }
    /// Maximum canonical encoding, using the widest supported descriptor fields.
    static var maximumControlBytes: Int64 {
        get throws {
            let id = UUID(uuidString: "FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF")!
            let wide = "18446744073709551615:18446744073709551615"
            let intent = Intent(version: 2, ownerID: id, inventoryID: id, generation: id,
                operationID: id, nonce: id, store: id.uuidString, parent: wide, storeParent: wide, names: names)
            let digest = String(repeating: "f", count: 64)
            let final = Final(version: 2, intentDigest: digest, identities: Array(repeating: wide, count: 5), progressDigests: Array(repeating: digest, count: 5))
            let progress = try names.map { Int64(try encode(Progress(version: 2, intentDigest: digest, name: $0, identity: wide, parentIdentity: wide)).count) }
            let parent = ParentCreation(version: 1, store: id.uuidString, storeParent: wide, parent: wide)
            let sum = try PhotoPreparationPolicy.add([Int64(encode(intent).count), Int64(encode(final).count), Int64(encode(parent).count)] + progress)
            guard sum <= PhotoPreparationPolicy.metadata else { throw SharedMediaStorageFailure.invalid }
            // Exact record maxima, three maximum marker payloads, and encoding
            // working copies; no persistent reservation after materialization.
            return try PhotoPreparationPolicy.add([sum, sum, 3 * 512])
        }
    }
}

/// Bounded descriptor reads and durable create-only control-file writes.
@MainActor
enum SharedMediaNativeControlFile {
    static func read(
        _ parent: Int32, _ name: String, synchronizeParent: Bool = true,
        maximumBytes: Int64 = PhotoPreparationPolicy.metadata,
        measurement: SharedMediaNativeInspectionMeasurement? = nil
    ) throws -> Data? {
        try readControl(parent, name, synchronizeFile: true, synchronizeParent: synchronizeParent,
            maximumBytes: maximumBytes, measurement: measurement)
    }
    static func readPublishedControl(
        _ parent: Int32, _ name: String, maximumBytes: Int64 = PhotoPreparationPolicy.metadata
    ) throws -> Data? {
        try readControl(parent, name, synchronizeFile: false, synchronizeParent: false,
            maximumBytes: maximumBytes, measurement: nil)
    }
    private static func readControl(_ parent: Int32, _ name: String, synchronizeFile: Bool, synchronizeParent: Bool,
                                    maximumBytes: Int64, measurement: SharedMediaNativeInspectionMeasurement?) throws -> Data? {
        let measurement = measurement ?? SharedMediaNativeInspectionMeasurement()
        let fd = openat(parent, name, O_RDONLY | O_NOFOLLOW | O_NONBLOCK | O_CLOEXEC)
        if fd < 0 { guard errno == ENOENT else { throw SharedMediaStorageFailure.conflict }; return nil }
        defer { Darwin.close(fd) }
        var before = stat(), after = stat(), named = stat()
        guard fstat(fd, &before) == 0, before.st_mode & S_IFMT == S_IFREG, before.st_nlink == 1,
              maximumBytes > 0, maximumBytes <= PhotoPreparationPolicy.metadata,
              before.st_size > 0, before.st_size <= maximumBytes else { throw SharedMediaStorageFailure.conflict }
        var bytes = [UInt8](repeating: 0, count: Int(before.st_size)); var offset = 0
        while offset < bytes.count {
            let count = bytes.withUnsafeMutableBytes { Darwin.read(fd, $0.baseAddress!.advanced(by: offset), $0.count - offset) }
            if count < 0 && errno == EINTR { continue }; guard count > 0 else { throw SharedMediaStorageFailure.unavailable }; offset += count
        }
        guard fstat(fd, &after) == 0, fstatat(parent, name, &named, AT_SYMLINK_NOFOLLOW) == 0,
              named.st_mode & S_IFMT == S_IFREG, named.st_nlink == 1,
              before.st_dev == named.st_dev, before.st_ino == named.st_ino,
              before.st_size == after.st_size, before.st_size == named.st_size,
              before.st_mtimespec.tv_sec == after.st_mtimespec.tv_sec, before.st_mtimespec.tv_nsec == after.st_mtimespec.tv_nsec,
              before.st_ctimespec.tv_sec == after.st_ctimespec.tv_sec, before.st_ctimespec.tv_nsec == after.st_ctimespec.tv_nsec else { throw SharedMediaStorageFailure.conflict }
        if synchronizeFile {
            try measurement.measure(.controlFileSync) {
                guard fsync(fd) == 0 else { throw SharedMediaStorageFailure.unavailable }
            }
        }
        if synchronizeParent { guard fsync(parent) == 0 else { throw SharedMediaStorageFailure.unavailable } }
        return Data(bytes)
    }
    static func write(_ parent: Int32, _ name: String, _ bytes: Data) throws {
        guard bytes.count <= PhotoPreparationPolicy.metadata else { throw SharedMediaStorageFailure.invalid }
        let fd = openat(parent, name, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0o600)
        guard fd >= 0 else { throw SharedMediaStorageFailure.conflict }; defer { Darwin.close(fd) }
        var offset = 0
        while offset < bytes.count {
            let count = bytes.withUnsafeBytes { Darwin.write(fd, $0.baseAddress!.advanced(by: offset), $0.count - offset) }
            if count < 0 && errno == EINTR { continue }; guard count > 0 else { throw SharedMediaStorageFailure.unavailable }; offset += count
        }
        guard fsync(fd) == 0, fsync(parent) == 0 else { throw SharedMediaStorageFailure.unavailable }
    }
}
