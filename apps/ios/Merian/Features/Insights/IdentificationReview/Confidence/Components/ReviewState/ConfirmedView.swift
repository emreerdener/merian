import SwiftUI

/// Form state showing that the user has explicitly confirmed the AI's primary identification.
struct ConfirmedView: View {
    var onReset: (() -> Void)?
    var unavailableReason: String?
    var undoEnabled = true
    var undoIdentifier = "ConfidenceUndoConfirmation"

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                Text("Match confirmed")
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.green)
                Spacer()
                if let onReset {
                    Button(action: onReset) {
                        Text("Undo").padding(12).contentShape(Rectangle()).padding(-12)
                    }
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.green)
                    .buttonStyle(.plain)
                    .disabled(!undoEnabled)
                    .accessibilityIdentifier(undoIdentifier)
                }
            }

            Text("You verified that the AI identified this subject correctly.")
                .font(.footnote)
                .foregroundColor(.secondary)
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
