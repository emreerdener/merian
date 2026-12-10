import Foundation
@testable import Merian
import SwiftData

enum OfflineSyncTestSupport {
    @MainActor
    static func makeIsolatedContext() throws -> ModelContext {
        let schema = Schema(CurrentSchema.models)
        let storeURL = URL.cachesDirectory
            .appendingPathComponent(UUID().uuidString + ".sqlite")
        let configuration = ModelConfiguration(
            schema: schema,
            url: storeURL
        )
        let container = try ModelContainer(
            for: schema,
            configurations: [configuration]
        )
        return ModelContext(container)
    }

    static func loadRepositorySource(
        at relativePath: String
    ) throws -> String {
        var searchURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
        for _ in 0..<8 {
            let sourceURL = searchURL.appendingPathComponent(relativePath)
            if FileManager.default.fileExists(atPath: sourceURL.path) {
                return try String(
                    contentsOf: sourceURL,
                    encoding: .utf8
                )
            }
            searchURL.deleteLastPathComponent()
        }

        throw CocoaError(.fileNoSuchFile)
    }

    static func normalizedSource(_ source: String) -> String {
        source
            .split(whereSeparator: { $0.isWhitespace })
            .joined(separator: " ")
    }

    static func declarationOwners(
        for declarations: [String], in files: [URL], relativeTo root: URL
    ) throws -> [String: [String]] {
        let patterns = declarations.map { declaration in
            let escaped = NSRegularExpression.escapedPattern(for: declaration)
            let pattern =
                #"(?m)^\s*(?:(?:private|fileprivate|internal|package|public|final|static|nonisolated)\s+)*"#
                + escaped
                + #"(?:\s*[:(<{=])"#
            return (declaration, pattern)
        }
        var owners: [String: [String]] = [:]
        for file in files {
            let source = try String(contentsOf: file, encoding: .utf8)
            let path = try file.testSourcePath(relativeTo: root)
            for (declaration, pattern) in patterns {
                guard source.range(of: declaration, options: .literal) != nil,
                      source.range(of: pattern, options: .regularExpression) != nil else { continue }
                owners[declaration, default: []].append(path)
            }
        }
        return owners
    }
}
