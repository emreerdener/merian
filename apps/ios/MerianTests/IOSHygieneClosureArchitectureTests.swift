import Foundation
import Testing

@Suite("iOS Hygiene Closure Architecture")
struct IOSHygieneClosureArchitectureTests {
    @Test func sharedLineCountMatchesPhysicalLines() {
        #expect(DatabaseActorTestSupport.lineCount(of: "") == 0)
        #expect(DatabaseActorTestSupport.lineCount(of: "one") == 1)
        #expect(DatabaseActorTestSupport.lineCount(of: "one\n") == 1)
        #expect(DatabaseActorTestSupport.lineCount(of: "one\ntwo") == 2)
        #expect(DatabaseActorTestSupport.lineCount(of: "one\ntwo\n") == 2)
    }

    @Test func sourceOwnershipResolvesCheckoutAliasesAndRejectsSiblings() throws {
        let manager = FileManager.default
        let scratch = manager.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let root = scratch.appendingPathComponent("checkout")
        let alias = scratch.appendingPathComponent("alias")
        let sibling = scratch.appendingPathComponent("checkout-other")
        try manager.createDirectory(at: root, withIntermediateDirectories: true)
        defer { try? manager.removeItem(at: scratch) }
        try manager.createDirectory(at: sibling, withIntermediateDirectories: false)
        try manager.createSymbolicLink(at: alias, withDestinationURL: root)
        let source = root.appendingPathComponent("Owner.swift")
        try Data().write(to: source)
        #expect(try source.testSourcePath(relativeTo: alias) == "Owner.swift")
        #expect(try alias.appendingPathComponent("Owner.swift").testSourcePath(relativeTo: root) == "Owner.swift")
        let children = try manager.contentsOfDirectory(at: root, includingPropertiesForKeys: nil)
        let ownerPaths = try children.map { try $0.testSourcePath(relativeTo: alias) }
        #expect(ownerPaths == ["Owner.swift"])
        let outside = sibling.appendingPathComponent("Owner.swift")
        try Data().write(to: outside)
        #expect(throws: CocoaError.self) { try outside.testSourcePath(relativeTo: root) }
    }

    @Test func oversizedProductionOwnersRemainAnExplicitInventory() throws {
        let policy = try IOSSourceSizePolicy.load(root: DatabaseActorTestSupport.repositoryRoot())
        let sources = try DatabaseActorTestSupport.swiftSources(
            below: Self.productionDirectory
        )
        let oversizedOwners = Set(
            sources.compactMap { source -> String? in
                DatabaseActorTestSupport.lineCount(of: source.contents) > policy.globalCeiling
                    ? source.relativePath
                    : nil
            }
        )

        #expect(oversizedOwners == policy.oversizedOwners)
        for (path, ceiling) in policy.sealedOwnerCeilings {
            let source = try #require(sources.first { $0.relativePath == path })
            #expect(
                DatabaseActorTestSupport.lineCount(of: source.contents) <= ceiling,
                "\(path) exceeds its reviewed sealed-owner ceiling"
            )
        }
    }

    private static let productionDirectory = "apps/ios/Merian"

}
