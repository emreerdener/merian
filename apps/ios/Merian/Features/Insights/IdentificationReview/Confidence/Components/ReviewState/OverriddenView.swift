import SwiftUI

/// Form state showing that the user has manually overridden the AI's identification with their own.
struct OverriddenView: View {
    let overrideName: String
    let aiScientificName: String
    var onUndo: (() -> Void)?
    var unavailableReason: String?
    var undoIdentifier = "ConfidenceUndoConfirmation"

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                Text("Your identification")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.green)
                Spacer()
                if let onUndo {
                    Button(action: onUndo) {
                        Text("Undo").padding(12).contentShape(Rectangle()).padding(-12)
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.green)
                    .buttonStyle(.plain)
                    .accessibilityIdentifier(undoIdentifier)
                }
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(overrideName)
                    .font(.title3.weight(.bold))
                    .foregroundColor(.primary)

                HStack(spacing: 6) {
                    Text("Replaced")
                        .foregroundColor(.secondary)
                    Text(aiScientificName)
                        .foregroundColor(.secondary)
                }
                .font(.subheadline)
            }
            if let unavailableReason {
                Text(unavailableReason).font(.callout).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(Color.green.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
