import SwiftUI

enum CaptureWorkspacePresentationBindings {
    static func isPresented<Item>(
        by item: Binding<Item?>
    ) -> Binding<Bool> {
        Binding(
            get: { item.wrappedValue != nil },
            set: { isPresented in
                if !isPresented {
                    item.wrappedValue = nil
                }
            }
        )
    }

    @MainActor
    static func offlineToast(
        for viewModel: CaptureWorkspaceViewModel
    ) -> Binding<ToastPayload?> {
        Binding(
            get: { viewModel.offlineToastMessage?.action?.id == .retry ? nil : viewModel.offlineToastMessage },
            set: { if viewModel.offlineToastMessage?.action?.id != .retry { viewModel.offlineToastMessage = $0 } }
        )
    }

    @MainActor
    static func retainedMediaToastAction(for viewModel: CaptureWorkspaceViewModel) -> Binding<(() -> Void)?> {
        Binding(get: { [viewModel] in
            guard let toast = viewModel.offlineToastMessage, toast.action?.id == .retry,
                  viewModel.canRecoverInitialDraft, viewModel.hasUnpresentedInitialMedia,
                  let session = viewModel.initialDraftSession else { return nil }
            let generation = viewModel.draftSession.generation
            return { [weak viewModel] in
                guard let viewModel, viewModel.offlineToastMessage?.id == toast.id,
                      viewModel.initialDraftSession === session,
                      viewModel.draftSession.generation == generation else { return }
                viewModel.retryInitialDraftPresentation()
            }
        }, set: { _ in }) // The action is derived from the current toast, not stored independently.
    }

    @MainActor
    static func restoreBottomChrome(
        isKeyboardVisible: Binding<Bool>,
        animated: Bool
    ) {
        guard isKeyboardVisible.wrappedValue else { return }
        let update = {
            isKeyboardVisible.wrappedValue = false
        }

        if animated {
            withAnimation(.easeOut(duration: 0.18), update)
        } else {
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction, update)
        }
    }
}
