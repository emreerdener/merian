import SwiftUI

/// The confirmed way out of an account state that cannot finish by itself.
struct DeviceResetButton: View {
    enum Purpose: Equatable {
        case startNewLibrary
        case signOutAndErase
        case continueWithoutTransfer(owner: UUID)

        var title: String {
            switch self {
            case .startNewLibrary: "Start a new library"
            case .signOutAndErase: "Sign out and erase this device"
            case .continueWithoutTransfer: "Continue without waiting"
            }
        }

        var message: String {
            switch self {
            case .startNewLibrary, .signOutAndErase:
                "This erases Naturebook’s scans and sign-in from this device. Scans that finished syncing to a signed-in account stay in that account. Unsynced changes and guest scans can’t be recovered."
            case .continueWithoutTransfer:
                "This clears the guest copy from this device so you can use your account now. Naturebook keeps trying to move your synced guest scans."
            }
        }

        var scope: DeviceReset.Scope {
            switch self {
            case .startNewLibrary, .signOutAndErase: .everything
            case .continueWithoutTransfer(let owner): .library(owner: owner)
            }
        }
    }

    let purpose: Purpose
    @State private var confirms = false
    @State private var needsReopen = false

    var body: some View {
        Button(purpose.title, role: .destructive) { confirms = true }
            .confirmationDialog(purpose.title, isPresented: $confirms, titleVisibility: .visible) {
                Button(purpose.title, role: .destructive) {
                    DeviceReset.request(purpose.scope)
                    needsReopen = true
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text(purpose.message)
            }
            .fullScreenCover(isPresented: $needsReopen) {
                DeviceResetPendingView().interactiveDismissDisabled()
            }
    }
}

struct DeviceResetPendingView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Close and reopen Naturebook").font(.headline)
            Text("Close Naturebook from the app switcher, then open it again. It finishes clearing this device when it opens.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 320)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}
