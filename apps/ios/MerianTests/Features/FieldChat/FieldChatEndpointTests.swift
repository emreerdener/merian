import Foundation
import Testing

@testable import Merian

@MainActor
struct FieldChatEndpointTests {
    @Test(arguments: [FieldChatSource.explorePost, .speciesDictionary])
    func reopeningSameSubjectKeepsUnacknowledgedQuestion(source: FieldChatSource) async throws {
        let subject = UUID().uuidString.lowercased(), request = UUID().uuidString.lowercased()
        let text = "Which feature distinguishes these species?"
        let earlierRequest = UUID().uuidString.lowercased(), conversation = UUID().uuidString.lowercased()
        let history = [InsightChatMessage.Role.user, .assistant].map { role in
            InsightChatMessage(id: UUID().uuidString, conversationId: conversation, scanId: subject, role: role,
                text: role == .user ? "Earlier question" : "Earlier reply", clientMessageId: earlierRequest,
                model: nil, isRefusal: false, refusalReason: nil, createdAt: Date(timeIntervalSince1970: 10))
        }
        var loads = 0, requests: [String] = []
        let endpoint = FieldChatTestSupport.endpoint(source: source, load: { id in
            loads += 1
            return InsightChatResponse(subjectId: id, conversationId: loads == 1 ? nil : conversation,
                messages: loads == 1 ? [] : history, limits: FieldChatTestSupport.defaultLimits)
        }, send: { id, body, requestID in
            #expect(id == subject && body == text)
            requests.append(requestID)
            throw URLError(.networkConnectionLost)
        })
        var account = FieldChatDependencies.Account(userID: UUID(), generation: 1)
        let model = InsightChatViewModel(source: source, dependencies: FieldChatTestSupport.dependencies(
            endpoint: endpoint, currentAccount: { account }, makeRequestId: { request }))
        #expect(await model.prepareForPresentation(scanId: subject))
        await model.loadIfNeeded(scanId: subject, isProActive: true)
        await model.send(text, scanId: subject)
        let pending = try #require(model.pendingUserMessage)
        #expect(pending.id == request && pending.text == text && !pending.isSending)
        #expect(await model.prepareForPresentation(scanId: subject))
        await model.loadIfNeeded(scanId: subject, isProActive: true)
        #expect(loads == 2 && model.messages == history && model.persistedMessageCount == 2)
        #expect(model.pendingUserMessage == pending)
        await model.retryFailedMessage(scanId: subject)
        #expect(requests == [request, request])
        model.editFailedMessage(scanId: subject)
        #expect(model.pendingUserMessage == nil && model.draftText == text)
        account = .init(userID: UUID(), generation: 2)
        #expect(model.draftText.isEmpty && !model.canSend)
        await model.sendDraft(scanId: subject)
        #expect(requests.count == 2)
    }

    enum ServerChange: CaseIterable { case deleted, replaced, answered, pending, localDelete, serverQuestionRemoved, caseOnly }

    @Test(arguments: ServerChange.allCases)
    func currentServerConversationTakesPrecedence(change: ServerChange) async throws {
        let subject = UUID().uuidString, conversation = UUID().uuidString, request = UUID().uuidString
        let other = UUID().uuidString, past = UUID().uuidString
        func message(_ role: InsightChatMessage.Role, _ requestID: String, in thread: String) -> InsightChatMessage {
            InsightChatMessage(id: UUID().uuidString, conversationId: thread, scanId: subject, role: role,
                text: "Synthetic turn", clientMessageId: requestID, model: nil, isRefusal: false, refusalReason: nil, createdAt: Date())
        }
        func response(_ thread: String?, _ messages: [InsightChatMessage]) -> InsightChatResponse {
            .init(subjectId: subject, conversationId: thread, messages: messages, limits: FieldChatTestSupport.defaultLimits)
        }
        let original = [message(.user, past, in: conversation), message(.assistant, past, in: conversation)]
        var server = response(conversation, original)
        if change == .serverQuestionRemoved {
            server = response(conversation, original + [message(.user, request, in: conversation)])
        }
        let endpoint = FieldChatTestSupport.endpoint(source: .explorePost, load: { _ in server },
            send: { _, _, _ in throw URLError(.networkConnectionLost) },
            delete: { _ in response(nil, []) })
        let model = InsightChatViewModel(source: .explorePost, dependencies: FieldChatTestSupport.dependencies(
            endpoint: endpoint, makeRequestId: { request }))
        #expect(await model.prepareForPresentation(scanId: subject))
        if change == .serverQuestionRemoved {
            await model.retryFailedMessage(scanId: subject)
        } else {
            await model.send("Synthetic turn", scanId: subject)
        }
        #expect(model.pendingUserMessage?.id == request.lowercased())
        switch change {
        case .localDelete:
            #expect(await model.deleteConversation(scanId: subject))
            #expect(model.messages.isEmpty && model.pendingUserMessage == nil)
            return
        case .caseOnly: server = response(conversation.lowercased(), original)
        case .deleted: server = response(nil, [])
        case .replaced:
            let newThread = UUID().uuidString
            server = response(newThread, [message(.user, other, in: newThread), message(.assistant, other, in: newThread)])
        case .answered:
            server = response(conversation, original + [message(.user, request.uppercased(), in: conversation),
                message(.assistant, request, in: conversation)])
        case .pending: server = response(conversation, original + [message(.user, other, in: conversation)])
        case .serverQuestionRemoved: server = response(conversation, original)
        }
        #expect(await model.prepareForPresentation(scanId: subject))
        if change == .caseOnly {
            #expect(model.pendingUserMessage?.id == request.lowercased() && model.messages == original)
        } else if change == .pending {
            #expect(model.pendingUserMessage?.id == other.lowercased() && model.messages == original)
        } else {
            #expect(model.pendingUserMessage == nil && model.messages == server.messages)
        }
        #expect(model.persistedMessageCount == server.messages.count)
    }

    @Test(arguments: [false, true], [false, true])
    func accountChangeFencesSuspendedPrivateChat(duringSend: Bool, sameUserReturns: Bool) async throws {
        let subject = UUID().uuidString, user = UUID()
        var account = FieldChatDependencies.Account(userID: user, generation: 1)
        let (entered, signal) = AsyncStream<Void>.makeStream()
        let (release, proceed) = AsyncStream<Void>.makeStream()
        var sends = 0, loads = 0
        let endpoint = FieldChatTestSupport.endpoint(source: .speciesDictionary, load: { id in
            loads += 1
            if loads == 2 && !duringSend {
                signal.yield()
                for await _ in release { break }
            }
            return FieldChatTestSupport.response(subjectId: id)
        }, send: { _, _, _ in
            sends += 1
            if duringSend {
                signal.yield()
                for await _ in release { break }
            }
            throw URLError(.networkConnectionLost)
        })
        let model = InsightChatViewModel(source: .speciesDictionary, dependencies:
            FieldChatTestSupport.dependencies(endpoint: endpoint, currentAccount: { account }))
        #expect(await model.prepareForPresentation(scanId: subject))
        let operation = Task { @MainActor in
            await model.send("Synthetic private question", scanId: subject)
            if !duringSend { _ = await model.prepareForPresentation(scanId: subject) }
        }
        for await _ in entered { break }
        #expect(model.pendingUserMessage?.text == "Synthetic private question")
        if duringSend {
            #expect(!(await model.deleteConversation(scanId: subject)))
        }
        account = .init(userID: sameUserReturns ? user : UUID(), generation: 3)
        #expect(model.pendingUserMessage == nil)
        model.editFailedMessage(scanId: subject)
        await model.retryFailedMessage(scanId: subject)
        #expect(model.draftText.isEmpty && sends == 1)
        proceed.yield()
        await operation.value
        #expect(await model.prepareForPresentation(scanId: subject))
        #expect(model.pendingUserMessage == nil && model.messages.isEmpty && !model.isSending && !model.isLoading)
    }

    @Test(arguments: [false, true])
    func staleReloadCannotReplaceRetryOrDelete(delete: Bool) async {
        let subject = UUID().uuidString, request = UUID().uuidString
        let conversation = UUID().uuidString
        let pair = [InsightChatMessage.Role.user, .assistant].map { role in
            InsightChatMessage(id: UUID().uuidString, conversationId: conversation, scanId: subject, role: role,
                text: "Synthetic turn", clientMessageId: request, model: nil, isRefusal: false, refusalReason: nil, createdAt: Date())
        }
        let (entered, signal) = AsyncStream<Void>.makeStream()
        let (release, proceed) = AsyncStream<Void>.makeStream()
        var loads = 0, sends = 0
        let endpoint = FieldChatTestSupport.endpoint(source: .explorePost, load: { id in
            loads += 1
            if loads == 2 {
                signal.yield()
                for await _ in release { break }
                return FieldChatTestSupport.response(subjectId: id, messages: [pair[0]])
            }
            return FieldChatTestSupport.response(subjectId: id)
        }, send: { id, _, _ in
            sends += 1
            if sends == 1 { throw URLError(.networkConnectionLost) }
            return FieldChatTestSupport.response(subjectId: id, messages: pair)
        })
        let model = InsightChatViewModel(source: .explorePost, dependencies:
            FieldChatTestSupport.dependencies(endpoint: endpoint, makeRequestId: { request }))
        #expect(await model.prepareForPresentation(scanId: subject))
        await model.send("Synthetic turn", scanId: subject)
        let oldLoad = Task { await model.load(scanId: subject) }
        for await _ in entered { break }
        if delete {
            #expect(await model.deleteConversation(scanId: subject))
        } else {
            await model.retryFailedMessage(scanId: subject)
        }
        proceed.yield()
        await oldLoad.value
        #expect(model.messages == (delete ? [] : pair) && model.pendingUserMessage == nil && !model.isLoading)
    }

    @Test func injectedEndpointOwnsLoadSendFeedbackDeleteAndEffects() async {
        let subjectId = "019facf5-74df-704b-878e-decb347ac1d0"
        let requestId = "019facf5-778f-7602-9b75-31101508b2b7"
        var loadedSubjects: [String] = []
        var sentValues: [(String, String, String)] = []
        var feedbackValues: [(String, String, InsightChatFeedbackRating)] = []
        var deletedSubjects: [String] = []
        var viewers: [UUID?] = []
        let viewer = FieldChatDependencies.Account(userID: UUID(), generation: 1)
        var effects: [FieldChatFeedbackEffect] = []

        let endpoint = FieldChatTestSupport.endpoint(
            source: .explorePost,
            load: {
                loadedSubjects.append($0)
                return FieldChatTestSupport.response(subjectId: $0)
            },
            send: {
                sentValues.append(($0, $1, $2))
                return FieldChatTestSupport.response(
                    subjectId: $0,
                    sendsRemainingToday: 19
                )
            },
            delete: {
                deletedSubjects.append($0)
                return FieldChatTestSupport.response(subjectId: $0)
            },
            recordViewer: { viewers.append($0) },
            submitFeedback: { subjectId, messageId, rating, _ in
                feedbackValues.append((subjectId, messageId, rating))
                return InsightChatFeedbackResponse(
                    ok: true,
                    subjectId: subjectId,
                    rating: rating,
                    messageId: messageId
                )
            }
        )
        let dependencies = FieldChatTestSupport.dependencies(
            endpoint: endpoint,
            currentAccount: { viewer },
            feedback: { effects.append($0) },
            makeRequestId: { requestId }
        )
        let viewModel = InsightChatViewModel(
            source: .explorePost,
            dependencies: dependencies
        )
        _ = viewModel.activateSubject(scanId: subjectId)

        await viewModel.load(scanId: subjectId)
        viewModel.setDraftText("  What habitat does it prefer?  ", scanId: subjectId)
        await viewModel.sendDraft(scanId: subjectId)
        _ = await viewModel.submitFeedback(
            scanId: subjectId,
            messageId: "message-1",
            rating: .helpful
        )
        #expect(await viewModel.deleteConversation(scanId: subjectId))

        #expect(loadedSubjects == [subjectId])
        #expect(sentValues.count == 1)
        #expect(sentValues.first?.0 == subjectId)
        #expect(sentValues.first?.1 == "What habitat does it prefer?")
        #expect(sentValues.first?.2 == requestId)
        #expect(feedbackValues.first?.0 == subjectId)
        #expect(feedbackValues.first?.1 == "message-1")
        #expect(feedbackValues.first?.2 == .helpful)
        #expect(deletedSubjects == [subjectId])
        #expect(viewers == [viewer.userID, viewer.userID, viewer.userID])
        #expect(effects.contains(.medium))
        #expect(effects.filter { $0 == .success }.count == 3)
    }

    @Test func staleLoadCannotReplaceNewSubject() async {
        let firstSubject = "019facf5-74df-704b-878e-decb347ac1d0"
        let secondSubject = "019facf5-74df-704b-878e-decb347ac1d1"
        let (firstGate, firstGateContinuation) = AsyncStream<Void>.makeStream()
        var firstLoadStarted = false
        let endpoint = FieldChatTestSupport.endpoint(load: { subjectId in
            if subjectId == firstSubject {
                firstLoadStarted = true
                for await _ in firstGate {
                    break
                }
                return FieldChatTestSupport.response(
                    subjectId: subjectId,
                    sendsRemainingToday: 11
                )
            }
            return FieldChatTestSupport.response(
                subjectId: subjectId,
                sendsRemainingToday: 7
            )
        })
        let viewModel = InsightChatViewModel(
            dependencies: FieldChatTestSupport.dependencies(endpoint: endpoint)
        )
        _ = viewModel.activateSubject(scanId: firstSubject)
        let firstLoad = Task { @MainActor in
            await viewModel.load(scanId: firstSubject)
        }
        while !firstLoadStarted {
            await Task.yield()
        }

        _ = viewModel.activateSubject(scanId: secondSubject)
        await viewModel.load(scanId: secondSubject)
        firstGateContinuation.yield()
        firstGateContinuation.finish()
        await firstLoad.value

        #expect(viewModel.isCurrentSubject(
            scanId: secondSubject,
            generation: viewModel.currentSubjectGeneration(scanId: secondSubject) ?? 0
        ))
        #expect(viewModel.limits.sendsRemainingToday == 7)
    }

    @Test func staleSendCannotMutateReplacementSubject() async {
        let firstSubject = "019facf5-74df-704b-878e-decb347ac1d0"
        let secondSubject = "019facf5-74df-704b-878e-decb347ac1d1"
        let (sendGate, sendGateContinuation) = AsyncStream<Void>.makeStream()
        var sendStarted = false
        var effects: [FieldChatFeedbackEffect] = []
        let endpoint = FieldChatTestSupport.endpoint(send: { subjectId, _, _ in
            sendStarted = true
            for await _ in sendGate {
                break
            }
            return FieldChatTestSupport.response(
                subjectId: subjectId,
                sendsRemainingToday: 3
            )
        })
        let viewModel = InsightChatViewModel(
            dependencies: FieldChatTestSupport.dependencies(
                endpoint: endpoint,
                feedback: { effects.append($0) }
            )
        )
        _ = viewModel.activateSubject(scanId: firstSubject)
        let send = Task { @MainActor in
            await viewModel.send("What did I find?", scanId: firstSubject)
        }
        while !sendStarted {
            await Task.yield()
        }

        _ = viewModel.activateSubject(scanId: secondSubject)
        sendGateContinuation.yield()
        sendGateContinuation.finish()
        await send.value

        #expect(viewModel.pendingUserMessage == nil)
        #expect(viewModel.limits.sendsRemainingToday == 20)
        #expect(effects == [.medium])
    }

    @Test func cancelledSendBecomesRetryableForTheCurrentSubject() async {
        let subjectId = "019facf5-74df-704b-878e-decb347ac1d0"
        let requestId = "019facf5-778f-7602-9b75-31101508b2b7"
        let (sendGate, sendGateContinuation) = AsyncStream<Void>.makeStream()
        var sendStarted = false
        let endpoint = FieldChatTestSupport.endpoint(send: { subjectId, _, _ in
            sendStarted = true
            for await _ in sendGate {
                break
            }
            try Task.checkCancellation()
            return FieldChatTestSupport.response(subjectId: subjectId)
        })
        let viewModel = InsightChatViewModel(
            dependencies: FieldChatTestSupport.dependencies(
                endpoint: endpoint,
                makeRequestId: { requestId }
            )
        )
        _ = viewModel.activateSubject(scanId: subjectId)

        let send = Task { @MainActor in
            await viewModel.send("What did I find?", scanId: subjectId)
        }
        while !sendStarted {
            await Task.yield()
        }

        send.cancel()
        sendGateContinuation.finish()
        await send.value

        #expect(!viewModel.isSending)
        #expect(viewModel.pendingUserMessage?.id == requestId)
        #expect(viewModel.pendingUserMessage?.text == "What did I find?")
        #expect(
            viewModel.pendingUserMessage?.deliveryState ==
                .failed(InsightChatViewModel.interruptedSendMessage)
        )
    }

    @Test func connectivityChangeBeforeScheduledPromptLoadClearsLoadingState() async {
        let subjectId = "019facf5-74df-704b-878e-decb347ac1d0"
        var promptRequestCount = 0
        let endpoint = FieldChatTestSupport.endpoint(suggestPrompts: { subjectId in
            promptRequestCount += 1
            return InsightChatPromptSuggestionsResponse(
                subjectId: subjectId,
                conversationId: nil,
                prompts: []
            )
        })
        let viewModel = InsightChatViewModel(
            dependencies: FieldChatTestSupport.dependencies(endpoint: endpoint)
        )
        _ = viewModel.activateSubject(scanId: subjectId)

        viewModel.refreshPromptSuggestionsAfterStateChange(
            scanId: subjectId,
            force: true
        )
        viewModel.updateConnectivity(isOnline: false)
        for _ in 0..<10 {
            await Task.yield()
        }

        #expect(promptRequestCount == 0)
        #expect(!viewModel.isLoadingPrompts)
        #expect(viewModel.suggestedPrompts.isEmpty)
    }

    @Test func latestPromptRefreshWinsWhenResponsesFinishOutOfOrder() async {
        let subjectId = "019facf5-74df-704b-878e-decb347ac1d0"
        var promptContinuations: [
            CheckedContinuation<InsightChatPromptSuggestionsResponse, Never>
        ] = []
        let endpoint = FieldChatTestSupport.endpoint(suggestPrompts: { subjectId in
            await withCheckedContinuation { continuation in
                promptContinuations.append(continuation)
            }
        })
        let viewModel = InsightChatViewModel(
            dependencies: FieldChatTestSupport.dependencies(endpoint: endpoint)
        )
        _ = viewModel.activateSubject(scanId: subjectId)

        viewModel.refreshPromptSuggestionsAfterStateChange(
            scanId: subjectId,
            force: true
        )
        while promptContinuations.count < 1 {
            await Task.yield()
        }
        viewModel.refreshPromptSuggestionsAfterStateChange(
            scanId: subjectId,
            force: true
        )
        while promptContinuations.count < 2 {
            await Task.yield()
        }

        let newestPrompts = [
            InsightChatPromptSuggestion(
                text: "Which current trait matters most?",
                category: "evidence"
            )
        ]
        promptContinuations[1].resume(returning: InsightChatPromptSuggestionsResponse(
            subjectId: subjectId,
            conversationId: nil,
            prompts: newestPrompts
        ))
        while viewModel.suggestedPrompts != newestPrompts {
            await Task.yield()
        }
        promptContinuations[0].resume(returning: InsightChatPromptSuggestionsResponse(
            subjectId: subjectId,
            conversationId: nil,
            prompts: [
                InsightChatPromptSuggestion(
                    text: "This stale prompt must not replace the latest result.",
                    category: "generic"
                )
            ]
        ))
        for _ in 0..<10 {
            await Task.yield()
        }

        #expect(viewModel.suggestedPrompts == newestPrompts)
        #expect(!viewModel.isLoadingPrompts)
    }

    @Test(arguments: [FieldChatSource.explorePost, .speciesDictionary])
    func publicConversationRequiresViewerBeforeTransport(source: FieldChatSource) async {
        let endpoint = FieldChatEndpoint.live(source: source)
        let subject = UUID().uuidString
        await #expect(throws: SupabaseAuthTransitionError.self) { try await endpoint.load(subject, nil) }
        await #expect(throws: SupabaseAuthTransitionError.self) {
            try await endpoint.send(subject, "Synthetic question", UUID().uuidString, nil)
        }
        await #expect(throws: SupabaseAuthTransitionError.self) { try await endpoint.delete(subject, nil) }
    }

    @Test func liveEndpointFactoryRetainsAllThreeSourceFamilies() {
        #expect(FieldChatEndpoint.live(source: .insightScan).source == .insightScan)
        #expect(FieldChatEndpoint.live(source: .explorePost).source == .explorePost)
        #expect(FieldChatEndpoint.live(source: .speciesDictionary).source == .speciesDictionary)
    }
}
