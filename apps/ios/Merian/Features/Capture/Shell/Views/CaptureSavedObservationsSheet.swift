import SwiftUI

struct CaptureSavedObservationsButton: View {
    let viewModel: CaptureWorkspaceViewModel

    var body: some View {
        if viewModel.canOpenSavedObservations {
            Button {
                viewModel.activeSheet = .savedObservations
            } label: {
                Image(systemName: "tray")
                    .font(.system(size: 20, weight: .semibold))
                    .captureAuxiliaryControl()
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Saved observations")
            .padding(.trailing, 20)
        }
    }
}

struct CaptureSavedObservationsSheet: View {
    let viewModel: CaptureWorkspaceViewModel
    @State private var entries: [CaptureInitialDraftAccess.Entry]?
    @State private var loadFailed = false
    @State private var reload = UUID()

    var body: some View {
        NavigationStack {
            Group {
                if loadFailed {
                    ContentUnavailableView {
                        Label("Saved observations unavailable", systemImage: "tray")
                    } actions: {
                        Button("Try again") {
                            loadFailed = false
                            reload = UUID()
                        }
                    }
                } else if let entries, entries.isEmpty {
                    ContentUnavailableView("No saved observations", systemImage: "tray")
                } else if let entries {
                    List(entries) { entry in
                        Button {
                            viewModel.resumeSavedInitialDraft(entry)
                        } label: {
                            VStack(alignment: .leading) {
                                if let date = entry.date {
                                    Text(date, format: .dateTime.month().day().hour().minute())
                                } else {
                                    Text("Saved observation")
                                }
                                if let count = entry.receipt?.value.items.filter({ !$0.sourceIDs.isEmpty }).count, count > 0 {
                                    Text("\(count) media items").font(.subheadline).foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                } else {
                    ProgressView("Loading saved observations…")
                }
            }
            .navigationTitle("Saved observations")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { viewModel.dismissActivePresentation() }
                }
            }
        }
        .task(id: reload) {
            do {
                let saved = try await viewModel.loadSavedInitialDrafts()
                try Task.checkCancellation()
                entries = saved
            } catch {
                if !Task.isCancelled { loadFailed = true }
            }
        }
    }
}
