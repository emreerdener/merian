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
            recoveryRequired: supabase.libraryAccountRecoveryRequired,
            authSessionGeneration: supabase.authSessionGeneration,
            hasCachedSessionAwaitingRefresh: supabase.hasCachedSessionAwaitingRefresh,
            activeTransitionKind: supabase.activeAuthTransition?.token.kind
        )
    }

    var body: some View {
        if title != nil, transitionBlocksLibrary {
            // The account cover is above this sheet and owns every action.
            Color(.systemBackground).ignoresSafeArea()
        } else if let title, presentation != .none {
            NavigationStack {
                VStack(spacing: 16) {
                    if presentation == .restoringSession {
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
        } else {
            content()
        }
    }
}

/// Signing in and signing out share one cover, from the moment the account
/// starts to change until the next screen is ready.
enum AccountCover: Equatable {
    case signingIn
    case signingOut
    /// Signed in, while the guest library still has to move to this account.
    case movingLibrary(needsAttention: Bool)

    static func resolve(
        isSigningOut: Bool,
        isFinishingSignIn: Bool,
        transferBlocksLibrary: Bool,
        transferNeedsAttention: Bool,
        transition: AuthTransitionKind?,
        phase: AuthTransitionPhase?
    ) -> Self? {
        if isSigningOut { return .signingOut }
        if transferBlocksLibrary { return .movingLibrary(needsAttention: transferNeedsAttention) }
        return isFinishingSignIn || isCompletingSignIn(transition, phase: phase) ? .signingIn : nil
    }

    /// Apple or Google keeps the screen until it hands sign-in back.
    static func isCompletingSignIn(_ transition: AuthTransitionKind?, phase: AuthTransitionPhase?) -> Bool {
        guard case .oauth = transition, let phase else { return false }
        return phase != .preparing && phase != .awaitingProvider
    }
}

struct LibraryTransitionPresentation: ViewModifier {
    @Environment(ProfileViewModel.self) private var profile
    @Bindable var supabase: SupabaseManager
    var dependencies: LibraryTransitionPresentationDependencies = .live
    @State private var reviewsPendingChanges = false
    @State private var isFinishingSignIn = false
    @State private var coverWindow = AccountCoverWindow()

    private var blocksLibrary: Bool {
        supabase.librarySignOutRecoveryPending || supabase.libraryTransferBlocksLibrary
    }

    private var isCompletingSignIn: Bool {
        AccountCover.isCompletingSignIn(supabase.activeAuthTransition?.token.kind, phase: supabase.activeAuthTransition?.phase)
    }

    private var coverState: AccountCoverState? {
        AccountCover.resolve(
            isSigningOut: profile.isSigningOut || supabase.librarySignOutRecoveryPending,
            isFinishingSignIn: isFinishingSignIn,
            transferBlocksLibrary: supabase.libraryTransferBlocksLibrary,
            transferNeedsAttention: supabase.libraryTransferResult == .needsAttention,
            transition: supabase.activeAuthTransition?.token.kind,
            phase: supabase.activeAuthTransition?.phase
        ).map {
            .init(cover: $0, isWorking: profile.isSigningOut || isFinishingSignIn || supabase.isAuthTransitionInProgress,
                  owner: supabase.currentUser?.id)
        }
    }

    func body(content: Content) -> some View {
        content
            .disabled(blocksLibrary)
            .allowsHitTesting(!blocksLibrary)
            .accessibilityHidden(blocksLibrary)
            .overlay {
                // Keeps the outgoing library hidden while the cover fades.
                if blocksLibrary { Color(.systemBackground).ignoresSafeArea() }
            }
            .onChange(of: coverState, initial: true) { _, state in
                guard let state else { return coverWindow.hide() }
                coverWindow.show(AccountCoverView(state: state) {
                    if state.cover == .signingOut {
                        await supabase.resumeLibrarySignOut()
                    } else {
                        await supabase.retryLibraryTransfer()
                    }
                })
            }
            .onChange(of: isCompletingSignIn) { _, isCompleting in
                if isCompleting { isFinishingSignIn = true } else { Task { await finishSignIn() } }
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

    /// A sign-in that did not succeed returns to the screen it started from.
    private func finishSignIn() async {
        if let user = supabase.currentUser, !user.isAnonymous, supabase.libraryTransitionIssue == nil {
            await dependencies.finishSignIn(user.id)
        }
        isFinishingSignIn = false
    }
}

struct AccountCoverState: Equatable {
    let cover: AccountCover
    let isWorking: Bool
    let owner: UUID?
}

/// The only screen shown while the account changes. Recovery actions wait until
/// an attempt has stopped; they do nothing while one is running.
struct AccountCoverView: View {
    let state: AccountCoverState
    let retry: () async -> Void
    @State private var hasStopped = false
    @State private var isRetrying = false

    private var isWorking: Bool { state.isWorking || isRetrying }

    var body: some View {
        if DeviceResetPresentation.shared.isPending {
            DeviceResetPendingView()
        } else {
            EmptyStateView(imageName: "journal-open", title: title, message: message) {
                if hasStopped { recoveryActions } else { ProgressView() }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground).ignoresSafeArea())
            .task(id: isWorking) {
                // A relaunch resumes sign-out a moment after this view appears.
                if !isWorking { try? await Task.sleep(for: .seconds(1)) }
                if !Task.isCancelled { hasStopped = !isWorking }
            }
        }
    }

    private var title: String {
        switch state.cover {
        case .signingOut: hasStopped ? "Sign-out didn’t finish" : "Signing you out"
        case .movingLibrary where hasStopped: "Signed in; finishing library transfer"
        case .signingIn, .movingLibrary: "Signing you in"
        }
    }

    private var message: String {
        switch state.cover {
        case .signingOut:
            hasStopped
                ? "Your library stays hidden until sign-out finishes."
                : "This clears your library from this device. Scans saved to your account stay there."
        case .movingLibrary(let needsAttention) where hasStopped:
            needsAttention
                ? "Transfer needs attention. Contact support before changing accounts. Recovery information is retained on this device."
                : "Your library will be available after the transfer finishes."
        case .signingIn, .movingLibrary:
            "Getting your profile and library ready."
        }
    }

    @ViewBuilder private var recoveryActions: some View {
        Button {
            Task {
                isRetrying = true
                await retry()
                isRetrying = false
            }
        } label: {
            Text(state.cover == .signingOut ? "Try again" : "Retry transfer").font(.subheadline).fontWeight(.semibold)
        }
        .buttonStyle(.borderedProminent)
        Group {
            if state.cover == .signingOut {
                DeviceResetButton(purpose: .signOutAndErase)
            } else if let owner = state.owner {
                DeviceResetButton(purpose: .continueWithoutTransfer(owner: owner))
            }
            if state.cover == .movingLibrary(needsAttention: true),
               let supportURL = URL(string: "mailto:\(PublicBrand.supportEmail)") {
                Link("Contact support", destination: supportURL)
            }
        }
        .font(.subheadline)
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
