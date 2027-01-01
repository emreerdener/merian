import SwiftUI

/// Distinguishes an explicit rejection from a replacement awaiting acceptance.
struct IncorrectIdentificationView: View {
    var review: LocalAIIdentificationReview
    var onUndo: (() -> Void)?
    var onConfirm: (() -> Void)?
    var unavailableReason: String?
    var undoEnabled = true
    var undoIdentifier = "IncorrectIdentificationUndoButton"

    private var color: Color { review.state == .aiRejected && !review.needsAttention ? .red : .orange }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: review.state == .aiRejected ? "xmark.circle.fill" : "questionmark.circle")
                    .foregroundColor(color)
                Text(IdentificationReviewNotice.title(review))
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(color)
                Spacer()
                if let onUndo {
                    Button(action: onUndo) {
                        Text("Undo").padding(12).contentShape(Rectangle()).padding(-12)
                    }
                        .font(.caption.weight(.semibold))
                        .foregroundColor(color)
                        .buttonStyle(.plain)
                        .disabled(!undoEnabled)
                        .accessibilityIdentifier(undoIdentifier)
                }
            }

            Text(IdentificationReviewNotice.explanation(review))
                .font(.footnote)
                .foregroundColor(.secondary)
            if let onConfirm {
                Button("Accept this identification", action: onConfirm)
                    .buttonStyle(.bordered)
                    .accessibilityIdentifier("ReanalysisProposalConfirmButton")
            }
            if let unavailableReason {
                Text(unavailableReason).font(.footnote).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(color.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}
