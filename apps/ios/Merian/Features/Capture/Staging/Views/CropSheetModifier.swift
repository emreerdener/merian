import SwiftUI

/// Crossfades staged-media review over the capture workspace, in the same view
/// hierarchy. The observation toolbar sits above this layer and stays mounted.
struct CropSheetModifier: ViewModifier {
    let viewModel: CaptureWorkspaceViewModel
    let toolbarHeight: CGFloat
    var onReviewSubmit: () async -> Void = {}

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Outlives the Shell session so outgoing content can finish fading.
    @State private var displayedSession: CaptureMediaReviewSession?
    @State private var isVisible = false
    @State private var usesDarkWindow = false

    private var animation: Animation? { reduceMotion ? nil : .easeInOut(duration: 0.25) }

    func body(content: Content) -> some View {
        ZStack {
            content
            if let session = displayedSession {
                CaptureMediaReviewView(workspace: viewModel, session: session,
                                       toolbarHeight: toolbarHeight, onSubmit: onReviewSubmit)
                    .id(session.id)
                    .background { if usesDarkWindow { CaptureReviewDarkWindow().transition(.identity) } }
                    .opacity(isVisible ? 1 : 0)
                    .allowsHitTesting(viewModel.mediaReviewSession?.id == session.id)
                    .onAppear(perform: reveal)
                    .transition(.identity)
            }
        }
        // Observe both owners: a session retired before this view updates still
        // leaves an occupied presentation that must be released.
        .onChange(of: [viewModel.mediaReviewSession?.id, viewModel.mediaReviewPresentationID], initial: true) { _, _ in
            if let session = viewModel.mediaReviewSession {
                displayedSession = session
            } else if let pendingID = viewModel.mediaReviewPresentationID {
                dismiss(sessionID: pendingID)
            }
        }
    }

    private func reveal() {
        guard viewModel.mediaReviewSession != nil else { return }
        withAnimation(animation) { isVisible = true } completion: {
            usesDarkWindow = isVisible
        }
    }

    private func dismiss(sessionID: UUID) {
        usesDarkWindow = false
        guard displayedSession?.id == sessionID else {
            // Nothing was mounted, so there is no animation to wait for.
            displayedSession = nil
            isVisible = false
            _ = viewModel.finishMediaReviewDismissal(sessionID: sessionID)
            return
        }
        withAnimation(animation) { isVisible = false } completion: {
            guard displayedSession?.id == sessionID else { return }
            displayedSession = nil
            _ = viewModel.finishMediaReviewDismissal(sessionID: sessionID)
        }
    }
}

/// Review is always black. Once it covers the workspace, a light-themed window
/// needs light status-bar text; restore the app's theme before it fades out.
private struct CaptureReviewDarkWindow: UIViewRepresentable {
    func makeUIView(context: Context) -> StyleView {
        let view = StyleView()
        view.isUserInteractionEnabled = false
        return view
    }

    func updateUIView(_ uiView: StyleView, context: Context) {}

    final class StyleView: UIView {
        private weak var styledWindow: UIWindow?
        private var previousStyle = UIUserInterfaceStyle.unspecified

        override func willMove(toWindow newWindow: UIWindow?) {
            super.willMove(toWindow: newWindow)
            guard newWindow !== styledWindow else { return }
            styledWindow?.overrideUserInterfaceStyle = previousStyle
            styledWindow = nil
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            guard let window, styledWindow == nil, window.traitCollection.userInterfaceStyle != .dark else { return }
            previousStyle = window.overrideUserInterfaceStyle
            styledWindow = window
            window.overrideUserInterfaceStyle = .dark
        }
    }
}
