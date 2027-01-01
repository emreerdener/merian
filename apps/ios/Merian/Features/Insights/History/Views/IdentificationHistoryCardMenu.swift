import SwiftUI

/// The native menu for one saved version. Actions remain owned by the History
/// model, which resolves them against this exact version.
struct IdentificationHistoryCardMenu: View {
    let row: IdentificationHistoryRow
    let isCurrent: Bool
    let actionsEnabled: Bool
    let action: (IdentificationHistoryViewModel.CardAction) -> Void
    var onViewReanalysisProgress: (() -> Void)?
    var onViewCommunityRequest: (() -> Void)?

    var body: some View {
        Menu {
            if !isCurrent {
                ControlGroup {
                    reviewButton("Correct", symbol: "checkmark.circle.fill", color: .systemGreen, choice: .confirm)
                        .tint(.green)
                        .disabled(!row.supportsConfirmation)
                        .accessibilityIdentifier("HistoryCorrectMenu")
                    reviewButton("Incorrect", symbol: "xmark.circle.fill", color: .systemRed, role: .destructive, choice: .reject)
                        .tint(.red)
                        .accessibilityIdentifier("HistoryIncorrectMenu")
                }
                .labelStyle(.titleAndIcon)
                Divider()
                Button("Use identification", systemImage: IdentificationSymbol.useIdentification) { choose(.use) }
                    .accessibilityIdentifier("HistoryRestore")
            }
            if let onViewCommunityRequest {
                Button("View community request", systemImage: "person.2", action: onViewCommunityRequest)
            } else {
                Button("Ask the community", systemImage: "person.2") { choose(.community) }
                    .disabled(!row.supportsCommunityRequest)
                    .accessibilityIdentifier("HistoryAskCommunity")
            }
            if let onViewReanalysisProgress {
                Button("View reanalysis progress", systemImage: "clock", action: onViewReanalysisProgress)
            } else {
                Button("Reanalyze species", systemImage: IdentificationSymbol.reanalyze) { choose(.reanalyze) }
                    .accessibilityIdentifier("HistoryReanalyze")
            }
        } label: {
            // A 44-point target that keeps the badge row at its drawn height.
            Image(systemName: "ellipsis").foregroundStyle(.primary)
                .frame(width: 44, height: 44).contentShape(Rectangle())
                .padding(.vertical, -10).padding(.trailing, -10)
        }
        .tint(Color(uiColor: .label))
        .disabled(!actionsEnabled)
        .accessibilityLabel("Actions for \(row.title)")
        .accessibilityIdentifier("HistoryActions_\(row.id.uuidString.lowercased())")
    }

    /// Menus draw template symbols in one color, so each review symbol carries its own.
    private func reviewButton(_ title: String, symbol: String, color: UIColor, role: ButtonRole? = nil,
                              choice: IdentificationHistoryViewModel.CardAction) -> some View {
        Button(role: role) { choose(choice) } label: {
            Label {
                Text(title)
            } icon: {
                if let image = UIImage(systemName: symbol)?.withTintColor(color, renderingMode: .alwaysOriginal) {
                    Image(uiImage: image)
                }
            }
        }
    }

    private func choose(_ choice: IdentificationHistoryViewModel.CardAction) {
        guard actionsEnabled else { return }
        action(choice)
    }
}
