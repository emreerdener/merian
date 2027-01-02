import SwiftData
import SwiftUI

enum LibraryAccountRecoveryPresentation: Equatable {
    case none
    case restoringSession
    case recoveryRequired

    static func resolve(
        recoveryRequired: Bool,
        authSessionGeneration: UInt64,
        hasCachedSessionAwaitingRefresh: Bool,
        activeTransitionKind: AuthTransitionKind?
    ) -> Self {
        guard recoveryRequired else { return .none }
        // Generation zero means the SDK has not delivered its initial event.
        // It is not evidence that the device's saved session is missing.
        if authSessionGeneration == 0
            || (authSessionGeneration == 1 && hasCachedSessionAwaitingRefresh)
            || activeTransitionKind == .anonymousBootstrap {
            return .restoringSession
        }
        return .recoveryRequired
    }
}

/// Account recovery belongs to private destinations, never the capture workspace.
struct LibraryAccountAccessView<Content: View>: View {
    @Environment(SupabaseManager.self) private var supabase
    @Environment(\.dismiss) private var dismiss
    let title: String?
    @ViewBuilder var content: () -> Content

    private var transitionBlocksLibrary: Bool {
        supabase.librarySignOutRecoveryPending
            || supabase.libraryTransferBlocksLibrary
    }

    private var presentation: LibraryAccountRecoveryPresentation {
        .resolve(
            recoveryRequired: supabase.libraryAccountRecoveryRequired || transitionBlocksLibrary,
            authSessionGeneration: supabase.authSessionGeneration,
            hasCachedSessionAwaitingRefresh: supabase.hasCachedSessionAwaitingRefresh,
            activeTransitionKind: supabase.activeAuthTransition?.token.kind
        )
    }

    var body: some View {
        if let title, presentation != .none {
            NavigationStack {
                VStack(spacing: 16) {
                    if transitionBlocksLibrary {
                        ProgressView("Finishing library changes")
                    } else if presentation == .restoringSession {
                        ProgressView("Restoring your library")
                    } else {
                        Text("Recover your library account").font(.headline)
                        Text("Sign in to the account that owns this library to see your saved scans. Guest libraries require their original session. You can keep capturing without signing in.")
                        Button("Sign in with Apple") { supabase.startAppleSignIn() }
                        Button("Sign in with Google") { Task { await supabase.signInWithGoogle() } }
                        DeviceResetButton(purpose: .startNewLibrary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.background)
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Close", systemImage: "xmark") { dismiss() }
                    }
                }
            }
            .transformEnvironment(\.isEnabled) { [transitionBlocksLibrary] enabled in
                enabled = enabled || transitionBlocksLibrary
            }
        } else {
            content()
        }
    }
}

struct LibraryTransitionPresentation: ViewModifier {
    @Bindable var supabase: SupabaseManager
    var dependencies: LibraryTransitionPresentationDependencies = .live
    @State private var reviewsPendingChanges = false

    private var transferBlocksLibrary: Bool {
        supabase.libraryTransferBlocksLibrary
    }

    private var blocksLibrary: Bool {
        supabase.librarySignOutRecoveryPending || transferBlocksLibrary
    }

    func body(content: Content) -> some View {
        content
            .disabled(blocksLibrary)
            .allowsHitTesting(!blocksLibrary)
            .accessibilityHidden(blocksLibrary)
            .overlay {
                if supabase.librarySignOutRecoveryPending {
                    LibrarySignOutProgressView(isWorking: supabase.isAuthTransitionInProgress) {
                        Task { await supabase.resumeLibrarySignOut() }
                    }
                } else if transferBlocksLibrary {
                    VStack(spacing: 16) {
                        Text("Signed in; finishing library transfer").font(.headline)
                        Text(supabase.libraryTransferResult == .needsAttention
                             ? "Transfer needs attention. Contact support before changing accounts. Recovery information is retained on this device."
                             : "Your library will be available after the transfer finishes.")
                        Button("Retry transfer") { Task { await supabase.retryLibraryTransfer() } }
                        if let owner = supabase.currentUser?.id {
                            DeviceResetButton(purpose: .continueWithoutTransfer(owner: owner))
                        }
                        if supabase.libraryTransferResult == .needsAttention,
                           let supportURL = URL(string: "mailto:\(PublicBrand.supportEmail)") {
                            Link("Contact support", destination: supportURL)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.background)
                }
            }
            .task {
                if supabase.librarySignOutRecoveryPending {
                    await supabase.resumeLibrarySignOut()
                }
            }
            .alert(supabase.libraryTransitionIssue == .accountRecoveryRequired
                   ? "Library account needs attention" : "Library changes need attention", isPresented: Binding(
                get: { supabase.libraryTransitionIssue != nil },
                set: { if !$0 { supabase.libraryTransitionIssue = nil } }
            )) {
                if supabase.libraryTransitionIssue == .accountRecoveryRequired {
                    Button("OK", role: .cancel) { }
                } else {
                    Button("Review pending changes") { reviewsPendingChanges = true }
                    Button("Keep syncing") {
                        Task { await dependencies.retrySynchronization() }
                    }
                    Button("Cancel", role: .cancel) { }
                }
            } message: {
                Text(supabase.libraryTransitionIssue?.message ?? "")
            }
            .sheet(isPresented: $reviewsPendingChanges) {
                LibraryPendingChangesView(supabase: supabase, dependencies: dependencies)
            }
    }
}

/// Covers the library while sign-out clears this device. Recovery actions wait
/// until an attempt has stopped; they do nothing while one is running.
struct LibrarySignOutProgressView: View {
    let isWorking: Bool
    let retry: () -> Void
    @State private var hasStopped = false

    var body: some View {
        EmptyStateView(
            imageName: "journal-open",
            title: hasStopped ? "Sign-out didn’t finish" : "Signing you out",
            message: hasStopped
                ? "Your library stays hidden until sign-out finishes."
                : "Clearing your library from this device. Scans saved to your account stay there."
        ) {
            if hasStopped {
                Button(action: retry) {
                    Text("Try again").font(.subheadline).fontWeight(.semibold)
                }
                .buttonStyle(.borderedProminent)
                DeviceResetButton(purpose: .signOutAndErase)
                    .font(.subheadline)
            } else {
                ProgressView()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.background)
        .task(id: isWorking) {
            // A relaunch resumes sign-out a moment after this view appears.
            if !isWorking { try? await Task.sleep(for: .seconds(1)) }
            if !Task.isCancelled { hasStopped = !isWorking }
        }
    }
}

struct LibraryPendingChangesView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var supabase: SupabaseManager
    var dependencies: LibraryTransitionPresentationDependencies = .live
    @Query private var scans: [OfflineQueuedScan]
    @Query private var jobs: [OfflineJobRecord]
    @Query private var records: [LocalScanRecord]

    /// A guest keeps the library when signing in, so everything still counts.
    /// Signing out of an account erases it and waits only for unsent work.
    private var saved: LibraryMutationInventory.SavedWork {
        guard let user = supabase.currentUser, !user.isAnonymous else { return .init() }
        return LibraryMutationInventory.savedWork(ownerID: user.id, records: records, queued: scans, jobs: jobs)
    }

    var body: some View {
        let saved = self.saved
        NavigationStack {
            List {
                Section("Restoration") {
                    Text(restorationMessage)
                    Text("Media availability is checked separately when each item is opened.")
                        .font(.footnote)
                }
                if supabase.libraryTransferResult != .completed {
                    Section("Library transfer") {
                        Text(supabase.libraryTransferResult == .needsAttention
                             ? "Transfer needs attention. Your recovery information is retained on this device."
                             : "Signed in; finishing library transfer")
                        Button("Retry transfer") { Task { await supabase.retryLibraryTransfer() } }
                    }
                }
                Section("Pending scans") {
                    ForEach(Self.unsentScans(scans, jobs: jobs, saved: saved)) { scan in
                        VStack(alignment: .leading) {
                            Text(scan.timestamp, style: .date)
                            Text(scan.queueNeedsAttention ? "Needs attention" : "Waiting to sync")
                                .foregroundStyle(.secondary)
                            Button("Review in library") { openLibrary() }
                            Button("Retry") {
                                dependencies.retryScan(scan.id)
                            }
                        }
                    }
                }
                Section("Other changes") {
                    ForEach(Self.otherChanges(jobs, scans: scans, saved: saved)) { job in
                        VStack(alignment: .leading) {
                            Text(label(for: job.kind))
                            Button("Review affected item") {
                                if let id = job.subjectId, job.kind != .cloudDeletion {
                                    dismiss()
                                    dependencies.openScan(id)
                                } else { openLibrary() }
                            }
                            Text(job.status == .needsAttention ? "Needs attention" : "Waiting to sync")
                                .foregroundStyle(.secondary)
                        }
                    }
                    Button("Retry synchronization") {
                        Task { await dependencies.retrySynchronization() }
                    }
                    Button("Open library to review or repair") { openLibrary() }
                }
                Text("Retrying does not discard your work. Start sign-in or sign-out again after your changes sync.")
                    .font(.footnote)
                Section {
                    DeviceResetButton(purpose: .signOutAndErase)
                }
            }
            .navigationTitle("Pending changes")
            .toolbar { Button("Done") { dismiss() } }
        }
    }

    /// A finished scan keeps its queue row until its originals are released.
    /// Its completed job tells it apart from one that still has to be sent.
    static func unsentScans(_ scans: [OfflineQueuedScan], jobs: [OfflineJobRecord],
                            saved: LibraryMutationInventory.SavedWork = .init()) -> [OfflineQueuedScan] {
        let finished = Set(jobs.filter { $0.kind == .scanIngestion && $0.status == .complete }.compactMap(\.subjectId))
        return scans.filter { !finished.contains($0.id) && !saved.scanIDs.contains($0.id.lowercased()) }
    }

    /// A scan's own job is listed with its scan, unless that scan left the
    /// queue: the job still holds the account and nothing else would show it.
    static func otherChanges(_ jobs: [OfflineJobRecord], scans: [OfflineQueuedScan],
                             saved: LibraryMutationInventory.SavedWork = .init()) -> [OfflineJobRecord] {
        let queued = Set(scans.map(\.id))
        return jobs.filter { job in
            guard job.status != .complete, job.status != .cancelled, !saved.jobIDs.contains(job.id) else { return false }
            return job.kind != .scanIngestion || !(job.subjectId.map(queued.contains) ?? false)
        }
    }

    private func openLibrary() {
        dismiss()
        dependencies.openLibrary()
    }

    private var restorationMessage: String {
        let state = dependencies.restoration()
        guard state.accountID == supabase.currentUser?.id else { return "Library restoration has not completed." }
        switch state.status {
        case .notStarted: return "Library restoration has not started."
        case .restoring: return "Restoring library"
        case .needsAttention: return "Library restoration needs attention. Retry synchronization."
        case .complete: return "Library restoration completed. Pending changes are shown below."
        }
    }

    private func label(for kind: OfflineJobKind) -> String {
        switch kind {
        case .scanIngestion: "Scan"
        case .cloudDeletion: "Scan deletion"
        case .identificationReviewSync, .observationAnalysisReviewSync: "Identification review"
        case .protectedInsightChatSync: "Field Chat"
        case .observationPublicationSync: "Identification sharing"
        case .observationReanalysisErasure: "Private media cleanup"
        case .observationReanalysisSync: "Reanalysis"
        case .collectionSync: "Collections and memberships"
        case .speciesPreferenceSync: "Species preferences"
        case .future: "Library change"
        }
    }
}
