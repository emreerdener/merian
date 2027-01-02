import SwiftUI

extension ConfidenceBadgePresentation.Style {
    /// Shared by the Insight badge, Identification, History and confidence scale.
    var color: Color {
        switch self {
        case .confirmed, .strong: .green
        case .incorrect: .red
        case .possible, .awaitingReview: .orange
        case .analyzing: .blue
        case .weak, .unknown: .gray
        }
    }
}

struct ConfidenceStatusBadge: View {
    let label: String
    let style: ConfidenceBadgePresentation.Style
    var symbol: String?

    var body: some View {
        HStack(spacing: 4) {
            if let symbol { Image(systemName: symbol).accessibilityHidden(true) }
            Text(label)
        }
        .identificationBadge(foreground: style.color, fill: style.color.opacity(0.14))
    }
}

struct CurrentIdentificationBadge: View {
    var body: some View {
        Text("Current")
            .identificationBadge(foreground: .secondary, fill: Color(uiColor: .tertiarySystemFill))
    }
}

/// Symbols introduced after the minimum supported iOS, with their fallbacks.
enum IdentificationSymbol {
    static var reanalyze: String {
        if #available(iOS 18.0, *) { return "arrow.trianglehead.2.counterclockwise.rotate.90" }
        return "arrow.triangle.2.circlepath"
    }
    static var useIdentification: String {
        if #available(iOS 26.0, *) { return "checkmark.seal.text.page" }
        return "checkmark.seal"
    }
}

/// Photo, date and names shared by the Identification and History cards.
struct IdentificationSpeciesRow<Thumbnail: View>: View {
    let title: String
    let scientificName: String?
    let date: Date?
    var note: String?
    @ViewBuilder var thumbnail: () -> Thumbnail

    var body: some View {
        HStack(spacing: 16) {
            thumbnail()
                .frame(width: 64, height: 64)
                .background(Color(uiColor: .tertiarySystemFill))
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                if let date {
                    Text("\(date, format: .dateTime.month().day().year()) · \(date, format: .dateTime.hour().minute())")
                        .font(.caption).foregroundStyle(.secondary)
                }
                if let note { Text(note).font(.caption).foregroundStyle(.secondary) }
                Text(title)
                    .font(.system(.title3, design: .serif).weight(.semibold))
                    .fixedSize(horizontal: false, vertical: true)
                if let scientificName, scientificName != title {
                    Text(scientificName).font(.subheadline).italic().foregroundStyle(.secondary)
                }
            }
        }
    }
}

extension View {
    fileprivate func identificationBadge(foreground: Color, fill: Color) -> some View {
        font(.caption.weight(.semibold))
            .lineLimit(1)
            .foregroundStyle(foreground)
            .padding(.horizontal, 12).padding(.vertical, 6)
            .background(fill, in: Capsule())
    }

    /// One card surface for every section of Identification and History.
    func identificationCard() -> some View {
        padding(20)
            .background(Color(uiColor: .secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).strokeBorder(Color(uiColor: .separator), lineWidth: 0.5))
            .shadow(color: .black.opacity(0.07), radius: 2, x: 0, y: 2)
    }
}
