import SwiftUI

public struct AnimatedList<Item: Hashable, Content: View>: View {
  private let items: [Item]
  private let content: (Item) -> Content

  public init(items: [Item], @ViewBuilder content: @escaping (Item) -> Content) {
    self.items = items
    self.content = content
  }
  public var body: some View {
    LazyVStack(spacing: PulseTheme.Space.sm) {
      ForEach(Array(items.enumerated()), id: \.element) { i, item in
        content(item).modifier(Arrival(index: i)).transition(
          .opacity.combined(with: .scale(scale: 0.96)))
      }
    }
  }
}
private struct Arrival: ViewModifier {
  let index: Int
  @Environment(\.pulseReducedMotion) var reduced
  @State private var visible = false
  func body(content: Content) -> some View {
    content.opacity(visible ? 1 : 0).offset(y: visible || reduced ? 0 : 12).blur(
      radius: visible || reduced ? 0 : 5
    )
    .onAppear {
      withAnimation(reduced ? nil : PulseTheme.Motion.expand.delay(Double(min(index, 6)) * 0.055)) {
        visible = true
      }
    }
  }
}
