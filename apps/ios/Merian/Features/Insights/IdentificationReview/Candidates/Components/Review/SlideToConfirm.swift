import SwiftUI

/// A pill-shaped drag-to-confirm control for identification-review actions.
struct SlideToConfirm: View {
    let label: String
    let onConfirm: () async -> Void
    let feedback: IdentificationReviewFeedbackDependencies
    var color: Color = .green

    @State private var dragOffset: CGFloat = 0
    @State private var isCompleted = false
    @State private var hasPlayedEdgeHaptic = false

    private let thumbSize: CGFloat = 36
    private let trackHeight: CGFloat = 60
    private let thumbInset: CGFloat = 12

    var body: some View {
        GeometryReader { geometry in
            let maxOffset = geometry.size.width
                - thumbSize
                - thumbInset * 2
            let progress: CGFloat = maxOffset > 0
                ? min(1, dragOffset / maxOffset)
                : 0

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(color.opacity(0.12))

                Capsule()
                    .fill(color.opacity(progress * 0.18))

                Text(label)
                    .font(.callout.weight(.semibold))
                    .foregroundColor(color)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .opacity(max(0, 1 - progress * 2.5))
                    .padding(.horizontal, thumbSize + thumbInset * 2)
                    .frame(maxWidth: .infinity, alignment: .center)

                thumb(maxOffset: maxOffset, progress: progress)
            }
        }
        .frame(height: trackHeight)
        .clipShape(Capsule())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityHint("Activate to confirm")
        .accessibilityAddTraits(.isButton)
        .accessibilityAction {
            guard !isCompleted else { return }
            feedback.lightImpact()
            isCompleted = true
        }
        .task(id: isCompleted) {
            guard isCompleted else { return }
            defer {
                dragOffset = 0
                isCompleted = false
                hasPlayedEdgeHaptic = false
            }
            do {
                try await Task.sleep(for: .milliseconds(380))
            } catch {
                return
            }
            guard !Task.isCancelled, isCompleted else { return }
            await onConfirm()
        }
    }

    private func thumb(maxOffset: CGFloat, progress: CGFloat) -> some View {
        Circle()
            .fill(color)
            .frame(width: thumbSize, height: thumbSize)
            .overlay(thumbSymbol)
            // The inset is part of the handle, so a 36-point circle still
            // offers a full-height 60-point target.
            .padding(thumbInset)
            .contentShape(Rectangle())
            .offset(x: dragOffset)
            .gesture(dragGesture(maxOffset: maxOffset, progress: progress))
            .animation(.interactiveSpring(), value: dragOffset)
    }

    @ViewBuilder private var thumbSymbol: some View {
        if isCompleted {
            ProgressView()
                .tint(.white)
                .transition(.scale.combined(with: .opacity))
        } else {
            Image(systemName: "chevron.right")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
        }
    }

    private func dragGesture(
        maxOffset: CGFloat,
        progress: CGFloat
    ) -> some Gesture {
        DragGesture(minimumDistance: 4)
            .onChanged { value in
                guard !isCompleted else { return }
                dragOffset = min(
                    max(0, value.translation.width),
                    maxOffset
                )
                if dragOffset >= maxOffset {
                    if !hasPlayedEdgeHaptic {
                        feedback.lightImpact()
                        hasPlayedEdgeHaptic = true
                    }
                } else {
                    hasPlayedEdgeHaptic = false
                }
            }
            .onEnded { _ in
                completeDrag(
                    progress: progress,
                    maxOffset: maxOffset
                )
            }
    }

    private func completeDrag(
        progress: CGFloat,
        maxOffset: CGFloat
    ) {
        guard !isCompleted else { return }
        if progress >= 0.88 {
            fire(maxOffset: maxOffset)
        } else {
            withAnimation(.spring(
                response: 0.45,
                dampingFraction: 0.72
            )) {
                dragOffset = 0
            }
            feedback.lightImpact()
        }
    }

    private func fire(maxOffset: CGFloat) {
        feedback.lightImpact()
        withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
            dragOffset = maxOffset
            isCompleted = true
        }
    }
}

#if DEBUG
#Preview("Idle") {
    SlideToConfirm(
        label: "Confirm Monarch Butterfly",
        onConfirm: {},
        feedback: .init()
    )
    .padding(.horizontal, 24)
}

#Preview("Dark") {
    SlideToConfirm(
        label: "Confirm Danaus plexippus",
        onConfirm: {},
        feedback: .init()
    )
    .padding(.horizontal, 24)
    .preferredColorScheme(.dark)
}
#endif
