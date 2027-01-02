import SwiftUI

struct ConfidenceSpectrum: View {
    let inferenceTier: String?

    var provenance: IdentificationResultProvenance?
    var explanation: String?

    var body: some View {
        VStack(spacing: 0) {
            if let bands = InferenceConfidencePolicy.displayBands(
                forInferenceTier: inferenceTier, provenance: provenance
            ) {
                let strongPct = Int(bands.strong * 100)
                let possiblePct = Int(bands.possible * 100)
                let isOpenAIPhoto = provenance?.supportsOpenAIPhotoDisplayBands == true
                ModelInfoSection(inferenceTier: inferenceTier, provenance: provenance,
                    explanation: isOpenAIPhoto ? nil : explanation)
                    .padding(.bottom, 24)

                SpectrumNode(
                    color: ConfidenceBadgePresentation.Style.strong.color,
                    nextColor: ConfidenceBadgePresentation.Style.possible.color,
                    percentage: "\(strongPct)% – 100%",
                    title: "Strong match",
                    description: isOpenAIPhoto
                        ? "The AI rates the visible diagnostic features as a strong match, with similar species ruled out by those features."
                        : "Extremely certain. The key morphological traits match the model flawlessly."
                )

                SpectrumNode(
                    color: ConfidenceBadgePresentation.Style.possible.color,
                    nextColor: ConfidenceBadgePresentation.Style.weak.color,
                    percentage: "\(possiblePct)% – \(strongPct - 1)%",
                    title: "Possible match",
                    description: isOpenAIPhoto
                        ? "A probable or likely match, but similar species may still fit the visible features."
                        : "A likely match, but key identifying traits may be obscured, blurry, or missing."
                )

                SpectrumNode(
                    color: ConfidenceBadgePresentation.Style.weak.color,
                    nextColor: nil,
                    percentage: "Below \(possiblePct)%",
                    title: "Weak match",
                    description: isOpenAIPhoto
                        ? "The AI finds too little diagnostic detail for a reliable match. Another angle or clearer photo may help."
                        : "The model is uncertain. Try capturing another angle or bringing it into focus."
                )
            } else {
                Text("Review the observation and its identifying traits to check this suggestion.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            AIMistakesBanner()
                .padding(.top, 32)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .identificationCard()
        .padding(.horizontal, 16)
    }
}

private struct AIMistakesBanner: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.yellow)
                    .font(.title3)

                Text("AI can make mistakes")
                    .font(.callout.bold())
                    .foregroundColor(.primary)
            }

            Text("While Naturebook uses advanced models, consider verifying critical identifications with experts, especially regarding toxicity or foraging.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
                .lineSpacing(4)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color.yellow.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .strokeBorder(Color.yellow.opacity(0.2), lineWidth: 1)
                )
        )
    }
}
