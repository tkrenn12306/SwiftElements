import SwiftUI

extension PulseTheme {
  public static var cardShape: RoundedRectangle {
    RoundedRectangle(cornerRadius: radius + 6, style: .continuous)
  }
  public static let cardPadding: CGFloat = 20
}

extension View {
  func cardShell(_ fill: Color = PulseTheme.panel) -> some View {
    background(fill, in: PulseTheme.cardShape)
      .clipShape(PulseTheme.cardShape)
      .overlay(
        PulseTheme.cardShape.strokeBorder(PulseTheme.border, lineWidth: 0.8).allowsHitTesting(false)
      )
      .shadow(color: .black.opacity(0.055), radius: 12, y: 6)
      .shadow(color: .black.opacity(0.035), radius: 2, y: 1)
  }
  func cardTag() -> some View {
    font(.system(.caption2, weight: .bold)).tracking(1.5)
  }
  func cardControl() -> some View {
    pulseSurface()
  }
}

struct CardPager: View {
  let count: Int
  let current: Int
  let go: (Int) -> Void
  var body: some View {
    PageDots(count: count, selection: Binding(get: { current }, set: { go($0) }))
  }
}

/// Clamp a signed drag or tilt around its resting position.
func bounded(_ value: CGFloat, _ limit: CGFloat = 1) -> CGFloat {
  max(-limit, min(limit, value))
}

/// Keep each scroll target equal to the visible width between the two edge insets.
struct CardRail<Content: View>: View {
  let count: Int
  @Binding var selection: Int
  let inset: CGFloat
  let spacing: CGFloat
  @ViewBuilder let content: (Int) -> Content
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var width: CGFloat = 0

  var body: some View {
    if count > 0 {
      let current = min(count - 1, max(0, selection))
      VStack(spacing: PulseTheme.Space.xs) {
        ScrollView(.horizontal) {
          LazyHStack(spacing: spacing) {
            ForEach(0..<count, id: \.self) { i in
              content(i).frame(width: width > 0 ? width * (1 - 2 * inset) : nil).id(i)
            }
          }.scrollTargetLayout()
        }
        .contentMargins(.horizontal, width * inset, for: .scrollContent)
        .scrollIndicators(.hidden)
        .scrollTargetBehavior(.viewAligned(limitBehavior: .always))
        .scrollPosition(
          id: Binding<Int?>(get: { current }, set: { if let i = $0 { selection = i } }),
          anchor: .center
        )
        .onGeometryChange(for: CGFloat.self) {
          $0.size.width
        } action: {
          width = $0
        }
        if count <= 9 {
          CardPager(count: count, current: current) { i in
            withAnimation(reduced ? nil : PulseTheme.Motion.change) { selection = i }
          }
        } else {
          Text("\(current+1) / \(count)").font(.caption.monospacedDigit()).foregroundStyle(
            PulseTheme.muted)
        }
      }
    }
  }
}
