import Foundation
import Testing
@testable import Merian

@Suite("Inactive photo content declaration parity", .serialized)
@MainActor
struct SharedMediaNativePhotoContentTests {
    typealias Content = SharedMediaNativePhotoContent
    typealias Recipe = SharedMediaNativePreparationRecipe
    typealias Fixture = SharedMediaNativeReceivingTestFixture

    @Test func closedWireTypesPreserveLocalSpellings() throws {
        for (local, mime) in [("public.jpeg", "image/jpeg"), ("public.png", "image/png"),
                              ("org.webmproject.webp", "image/webp"), ("public.heic", "image/heic"), ("public.heif", "image/heif")] {
            #expect(try Content.wireContentType(local) == mime)
            #expect(try Content.wireContentType(mime) == mime)
        }
        for type in ["", "public.image", "public.gif", "IMAGE/JPEG", "image/jpeg; charset=utf-8", "audio/mp4"] {
            #expect(throws: (any Error).self) { _ = try Content.wireContentType(type) }
        }
    }

    private func id(_ n: Int) -> UUID { UUID(uuidString: String(format: "00000000-0000-4000-8000-%012d", n))! }
    private func role(_ n: Int, bytes: Int64 = 1, mime: String = "image/jpeg", hash: String = String(repeating: "a", count: 64)) -> Content.Role {
        .init(referenceID: id(n), byteCount: bytes, sha256: hash, contentType: mime)
    }
    private func recipe(scale: Double = 1, turns: Int = 0) -> Recipe {
        .init(format: .stillImage, isPro: false, cropDisplaySize: nil, quarterTurns: turns, scale: scale, offsetX: -0.0, offsetY: 0)
    }
    private func photo(firstID: Int = 3, mime: String = "image/jpeg", count: Int64 = 1,
                       hash: String = String(repeating: "a", count: 64), recipe: Recipe? = nil) -> Content.Photo {
        .init(source: role(firstID, bytes: count, mime: mime, hash: hash), ai: role(firstID + 1, bytes: count),
              display: role(firstID + 2, bytes: count), recipe: recipe ?? self.recipe())
    }
    private func content(photos: [Content.Photo]? = nil, contexts: [ObservationContext] = []) throws -> Content {
        try .init(scanID: id(1), packageID: id(2), photos: photos ?? [photo()], contexts: contexts)
    }
    private func object(_ value: Content) throws -> [String: Any] {
        try #require(JSONSerialization.jsonObject(with: value.canonicalBytes) as? [String: Any])
    }
    // Exact independent Deno fixture; host preflight checks this literal against its source.
    private static let golden = #"{"contexts":[{"text_utf8_base64":"IO+7v2EAZcyB8J+mrQo="}],"contract":"client_prepared_media_v1","kind":"initial_photo","package_id":"00000000-0000-4000-8000-000000000002","photos":[{"ai":{"byte_count":1,"declared_content_type":"image/jpeg","reference_id":"00000000-0000-4000-8000-000000000004","sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"},"display":{"byte_count":1,"declared_content_type":"image/jpeg","reference_id":"00000000-0000-4000-8000-000000000005","sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"},"ordinal":0,"recipe":{"camera_vertical_center_bits":null,"crop_display_size_bits":null,"format":"nativeStillImageV1","is_pro":false,"offset_x_bits":"8000000000000000","offset_y_bits":"0000000000000000","quarter_turns":0,"scale_bits":"3ff0000000000000"},"source":{"byte_count":1,"declared_content_type":"image/jpeg","reference_id":"00000000-0000-4000-8000-000000000003","sha256":"aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"}}],"resource_profile":"P1-L1","scan_id":"00000000-0000-4000-8000-000000000001","version":1}"#
}
