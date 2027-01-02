import SwiftUI

/// Rendering only. Every menu callback is resolved against this version by the
/// existing History owner before it can select, review, share or reanalyze.
struct IdentificationHistoryCard<Controls: View>: View {
    let row: IdentificationHistoryRow
    let isCurrent: Bool
    let actionsEnabled: Bool
    let action: (IdentificationHistoryViewModel.CardAction) -> Void
    var thumbnail: UIImage?
    var onViewReanalysisProgress: (() -> Void)?
    var onViewCommunityRequest: (() -> Void)?
    @ViewBuilder var controls: () -> Controls

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                // The expanded current card states a rejection in its banner.
                if row.isMarkedIncorrect && !isCurrent {
                    ConfidenceStatusBadge(label: "Incorrect", style: .incorrect, symbol: "xmark.circle.fill")
                } else if let confidence = row.confidence {
                    ConfidenceStatusBadge(label: confidence, style: row.confidenceStyle)
                }
                if isCurrent { CurrentIdentificationBadge() }
                Spacer(minLength: 0)
                IdentificationHistoryCardMenu(row: row, isCurrent: isCurrent,
                    actionsEnabled: actionsEnabled, action: action,
                    onViewReanalysisProgress: onViewReanalysisProgress,
                    onViewCommunityRequest: onViewCommunityRequest)
            }
            IdentificationSpeciesRow(title: row.title, scientificName: row.scientificName, date: row.completedAt,
                note: row.isImported ? "Imported saved identification" : nil) {
                if let thumbnail {
                    Image(uiImage: thumbnail).resizable().scaledToFill()
                } else {
                    Image(systemName: "photo").font(.title2).foregroundStyle(.secondary)
                }
            }
            if isCurrent { controls() }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .identificationCard()
        .accessibilityElement(children: .contain)
        .accessibilityIdentifier("HistoryRow_\(row.id.uuidString.lowercased())")
        .accessibilityLabel([row.title, row.scientificName, isCurrent ? "Current" : nil, row.review].compactMap { $0 }.joined(separator: ", "))
    }

}
