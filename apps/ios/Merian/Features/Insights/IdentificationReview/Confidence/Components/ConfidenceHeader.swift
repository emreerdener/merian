import SwiftUI

struct ConfidenceHeader: View {
    let title: String
    var showsExplanation: Bool = true
    static let explanation = "Naturebook’s confidence score is the AI model’s estimate of how likely the identification is to be correct, based on the available identification evidence."
    
    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(.title, design: .serif).weight(.bold))
                    .foregroundStyle(.primary)
                
                if showsExplanation {
                    Text(Self.explanation)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                        .lineSpacing(4)
                }
            }
        }
    }
}
