import Foundation

struct FieldChatEndpoint {
    typealias Load = @MainActor (String, UUID?) async throws -> InsightChatResponse
    typealias Send = @MainActor (String, String, String, UUID?) async throws -> InsightChatResponse
    typealias Delete = @MainActor (String, UUID?) async throws -> InsightChatResponse
    typealias SubmitFeedback = @MainActor (
        String,
        String,
        InsightChatFeedbackRating,
        String?
    ) async throws -> InsightChatFeedbackResponse
    typealias SubmitFeatureFeedback = @MainActor (
        String,
        InsightChatFeatureFeedbackSentiment?,
        String?
    ) async throws -> InsightChatFeatureFeedbackResponse
    typealias SummarizeNotes = @MainActor (String) async throws -> InsightChatSummaryResponse
    typealias SuggestPrompts = @MainActor (String) async throws -> InsightChatPromptSuggestionsResponse

    let source: FieldChatSource
    let load: Load
    let send: Send
    let delete: Delete
    let submitFeedback: SubmitFeedback
    let submitFeatureFeedback: SubmitFeatureFeedback?
    let summarizeNotes: SummarizeNotes?
    let suggestPrompts: SuggestPrompts
}

extension FieldChatEndpoint {
    @MainActor
    static func live(
        source: FieldChatSource,
        client: MerianNetworkClient = .shared
    ) -> Self {
        switch source {
        case .insightScan:
            FieldChatEndpoint(
                source: source,
                load: { scanID, _ in try await client.loadInsightChat(scanId: scanID) },
                send: { scanID, text, request, _ in
                    try await client.sendInsightChatMessage(
                        scanId: scanID,
                        messageText: text,
                        clientMessageId: request
                    )
                },
                delete: { subject, _ in try await client.deleteInsightChat(scanId: subject) },
                submitFeedback: {
                    try await client.submitInsightChatFeedback(
                        scanId: $0,
                        messageId: $1,
                        rating: $2,
                        note: $3
                    )
                },
                submitFeatureFeedback: {
                    try await client.submitInsightChatFeatureFeedback(
                        scanId: $0,
                        sentiment: $1,
                        note: $2
                    )
                },
                summarizeNotes: {
                    try await client.summarizeInsightChatForFieldNotes(scanId: $0)
                },
                suggestPrompts: {
                    try await client.suggestInsightChatPrompts(scanId: $0)
                }
            )
        case .explorePost:
            FieldChatEndpoint(
                source: source,
                load: { subject, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.loadExplorePostChat(postId: subject, expectedAuthUserID: owner)
                },
                send: { subject, text, request, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.sendExplorePostChatMessage(
                        postId: subject,
                        messageText: text,
                        clientMessageId: request,
                        expectedAuthUserID: owner
                    )
                },
                delete: { subject, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.deleteExplorePostChat(postId: subject, expectedAuthUserID: owner)
                },
                submitFeedback: {
                    try await client.submitExplorePostChatFeedback(
                        postId: $0,
                        messageId: $1,
                        rating: $2,
                        note: $3
                    )
                },
                submitFeatureFeedback: nil,
                summarizeNotes: nil,
                suggestPrompts: {
                    try await client.suggestExplorePostChatPrompts(postId: $0)
                }
            )
        case .speciesDictionary:
            FieldChatEndpoint(
                source: source,
                load: { subject, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.loadSpeciesDictionaryChat(speciesId: subject, expectedAuthUserID: owner)
                },
                send: { subject, text, request, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.sendSpeciesDictionaryChatMessage(
                        speciesId: subject,
                        messageText: text,
                        clientMessageId: request,
                        expectedAuthUserID: owner
                    )
                },
                delete: { subject, owner in
                    guard let owner else { throw SupabaseAuthTransitionError.signOutSessionChanged }
                    return try await client.deleteSpeciesDictionaryChat(speciesId: subject, expectedAuthUserID: owner)
                },
                submitFeedback: {
                    try await client.submitSpeciesDictionaryChatFeedback(
                        speciesId: $0,
                        messageId: $1,
                        rating: $2,
                        note: $3
                    )
                },
                submitFeatureFeedback: nil,
                summarizeNotes: nil,
                suggestPrompts: {
                    try await client.suggestSpeciesDictionaryChatPrompts(speciesId: $0)
                }
            )
        }
    }
}
