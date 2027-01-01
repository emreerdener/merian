import SwiftUI

struct ModelInfoSection: View {
    let inferenceTier: String?
    var provenance: IdentificationResultProvenance?
    var explanation: String?

    private var isPro: Bool { inferenceTier == "pro" }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Image(systemName: "sparkles")
                    .foregroundColor(.secondary)
                Text("Confidence score")
                    .font(.system(.headline))
                    .foregroundColor(.primary)
            }

            if let explanation {
                Text(explanation)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineSpacing(2)
            }

            HStack(alignment: .top, spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text(PublicBrand.aiName)
                            .font(.system(.title3, weight: .bold))
                            .foregroundStyle(.primary)
                        if provenance?.supportsOpenAIPhotoDisplayBands != true {
                            Text(isPro ? "Pro" : "Flash")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(isPro ? Color.indigo : Color.secondary)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(
                                    Capsule()
                                        .fill(isPro ? Color.indigo.opacity(0.12) : Color.secondary.opacity(0.1))
                                )
                        }
                    }

                    Text(ConfidenceExplanationPresentation.modelDescription(
                        inferenceTier: inferenceTier, provenance: provenance
                    ))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                        .lineSpacing(2)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(isPro ? Color.indigo.opacity(0.1) : Color.secondary.opacity(0.1))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(isPro ? Color.indigo.opacity(0.2) : Color.secondary.opacity(0.2), lineWidth: 1)
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
