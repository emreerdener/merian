import SwiftData
import SwiftUI

extension InsightSheetView {
    func historyAction(scanId: String?, generation: UInt64, embedded: Bool = false) -> (() -> Void)? {
        _ = historyAvailabilityRevision
        // A partial local cache is not evidence that History has no entries.
        // Opening the existing session validates ownership and loads its page.
        guard let scanId, let access = dependencies.historyAccess else { return nil }
        return {
            guard viewModel.isPresentingLocalRecord(scanId: scanId, generation: generation),
                  historyModel == nil, historyOpeningTask == nil else { return }
            historyOpeningFailed = false
            let token = UUID()
            historyOpeningToken = token
            if embedded { identificationHistoryVisible = true } else if !requestShellPresentation(.identificationHistory(scanId: scanId, generation: generation)) {
                historyOpeningToken = nil
                return
            }
            historyOpeningTask = Task { @MainActor in
                defer {
                    if historyOpeningToken == token { historyOpeningTask = nil; historyOpeningToken = nil }
                }
                var diagnosticStage = ObservationHistoryDiagnostics.Stage.historyOpen
                var openedService: IdentificationHistoryDependencies?
                do {
                    let service: IdentificationHistoryDependencies
                    if let open = access.openImportingSaved { service = try await open(scanId, modelContext.container) } else { service = try access.open(scanId, modelContext.container) }
                    guard !Task.isCancelled, historyOpeningToken == token,
                          viewModel.isPresentingLocalRecord(scanId: scanId, generation: generation) else { service.close(); return }
                    openedService = service
                    if service.publicationConsent != nil {
                        diagnosticStage = .historyContext
                        let context = try service.context()
                        publicationContinuation.bind(owner: context.owner, observation: try ObservationHistoryPage.uuid(scanId),
                            container: modelContext.container)
                    }
                    historyModel?.close()
                    historyModel = IdentificationHistoryViewModel(dependencies: service, isPresented: {
                        viewModel.isPresentingLocalRecord(scanId: scanId, generation: generation)
                    }, didAdmit: {
                        viewModel.refreshAcknowledgedHistory(scanId: scanId, generation: generation,
                            container: modelContext.container, inferenceEngine: inferenceEngine)
                    }, handoffReanalysis: access.requestReanalysis.map { dispatch in { action in
                        guard viewModel.isPresentingLocalRecord(scanId: scanId, generation: generation),
                              activeShellPresentation == (embedded ? .identification(scanId: scanId, generation: generation) : .identificationHistory(scanId: scanId, generation: generation)),
                              pendingHistoryReanalysis == nil else { return false }
                        pendingHistoryReanalysis = .init(scanID: scanId, generation: generation, action: action, dispatch: dispatch)
                        dismissActiveShellPresentation()
                        return true
                    } }, publicationContinuation: publicationContinuation)
                    viewModel.refreshAcknowledgedHistory(scanId: scanId, generation: generation,
                        container: modelContext.container, inferenceEngine: inferenceEngine)
                } catch {
                    openedService?.close()
                    guard !Task.isCancelled, historyOpeningToken == token,
                          viewModel.isPresentingLocalRecord(scanId: scanId, generation: generation) else { return }
                    ObservationHistoryDiagnostics.failure(error, at: diagnosticStage)
                    if embedded {
                        // A toast on Insights is covered by the Identification sheet.
                        // Keep failures in the same navigation destination as History.
                        historyOpeningFailed = true
                        identificationHistoryVisible = true
                    } else {
                        historyOpeningFailed = true
                    }
                }
            }
        }
    }

    func resetHistoryPresentation() {
        cancelHistoryOpening()
        historyModel?.close(); historyModel = nil
        historyOpeningFailed = false
        identificationHistoryVisible = false
    }

    func cancelHistoryOpening() {
        historyOpeningToken = nil
        historyOpeningTask?.cancel(); historyOpeningTask = nil
    }

    @ViewBuilder
    func historyDestination(scanID: String, generation: UInt64) -> some View {
        if let historyModel { IdentificationHistorySheet(model: historyModel, candidateRendering: dependencies.candidateRendering) } else if historyOpeningFailed { historyOpeningFailureContent(scanID: scanID, generation: generation, embedded: false) } else { historyOpeningContent }
    }

    var historyOpeningContent: some View {
        ProgressView("Opening History…")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .navigationTitle("History")
            .accessibilityIdentifier("IdentificationHistoryOpening")
    }

    func historyOpeningFailureContent(scanID: String, generation: UInt64, embedded: Bool = true) -> some View {
        ContentUnavailableView {
            Label("History unavailable", systemImage: "clock.arrow.circlepath")
        } description: {
            Text("Identification history couldn’t be opened. Your saved scan is unchanged.")
        } actions: {
            Button("Try again") { historyAction(scanId: scanID, generation: generation, embedded: embedded)?() }
                .accessibilityIdentifier("IdentificationHistoryOpenRetry")
        }
        .navigationTitle("History")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Close", action: dismissActiveShellPresentation)
                    .accessibilityIdentifier("IdentificationHistoryFailureClose")
            }
        }
    }

    func resumeHistoryReanalysis(scanID: String, generation: UInt64) {
        let pending = pendingHistoryReanalysis
        pendingHistoryReanalysis = nil
        guard let pending, pending.scanID == scanID, pending.generation == generation else { return }
        do {
            try pending.resume { id, generation in viewModel.isPresentingLocalRecord(scanId: id, generation: generation) }
        } catch {
            viewModel.state.toastMessage = .error("This scan changed. Open history again before reanalyzing.")
        }
    }
}
