import SwiftUI

public struct FlipCard<First: View, Second: View>: View {
  private let front: First
  private let back: Second
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var flipped = false
  @GestureState(resetTransaction: Transaction(animation: PulseTheme.Motion.release)) private
    var turn: Double = 0
  public init(@ViewBuilder front: () -> First, @ViewBuilder back: () -> Second) {
    self.front = front()
    self.back = back()
  }
  public var body: some View {
    let angle = (flipped ? 180.0 : 0.0) + turn

    ZStack {
      front.modifier(FlipFace(angle: reduced ? 0 : angle)).opacity(
        reduced && flipped ? 0 : 1
      ).accessibilityHidden(flipped)
      back.modifier(FlipFace(angle: reduced ? 0 : angle - 180)).opacity(
        reduced && !flipped ? 0 : 1
      ).accessibilityHidden(!flipped)
    }.contentShape(PulseTheme.cardShape)
      .shadow(color: .black.opacity(0.14), radius: 14, y: 8)
      .onTapGesture { flipped.toggle() }
      .simultaneousGesture(
        DragGesture(minimumDistance: 12).updating($turn) { v, state, _ in
          guard !reduced, abs(v.translation.width) > abs(v.translation.height) else { return }
          state = min(abs(v.translation.width) * 0.82, 150) * (flipped ? -1 : 1)
        }.onEnded { v in
          if abs(v.translation.width) > abs(v.translation.height),
            abs(v.predictedEndTranslation.width) > 78
          {
            flipped.toggle()
          }
        }
      )
      .accessibilityElement(children: .combine).accessibilityAddTraits(.isButton)
      .accessibilityAction { flipped.toggle() }
      .sensoryFeedback(.selection, trigger: flipped)
      .animation(
        reduced ? .easeOut(duration: 0.2) : .spring(duration: 0.67, bounce: 0.13), value: flipped
      )
      .accessibilityHint("Flip card")
  }
}
private struct FlipFace: ViewModifier, Animatable {
  nonisolated var angle: Double
  nonisolated var animatableData: Double {
    get { angle }
    set { angle = newValue }
  }
  func body(content: Content) -> some View {
    content.rotation3DEffect(.degrees(angle), axis: (0, 1, 0), perspective: 0.64).opacity(
      abs(angle) < 90 ? 1 : 0)
  }
}
