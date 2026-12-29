import SwiftUI

public struct LikeButton: View {
  @State private var liked: Bool
  @Environment(\.pulseReducedMotion) private var reduced
  private var external: Binding<Bool>?
  private var count: Binding<Int>?
  public init(liked: Binding<Bool>, count: Binding<Int>) {
    self._liked = State(initialValue: liked.wrappedValue)
    external = liked
    self.count = count
    changed = { _ in }
  }
  private let changed: (Bool) -> Void

  public init(liked: Bool = false, changed: @escaping (Bool) -> Void) {
    _liked = State(initialValue: liked)
    self.changed = changed
  }

  public var body: some View {
    let active = external?.wrappedValue ?? liked
    HStack {
      Button {
        liked = !active
        external?.wrappedValue = liked
        if let count { count.wrappedValue = max(0, count.wrappedValue + (liked ? 1 : -1)) }
        changed(liked)
      } label: {
        Image(systemName: active ? "heart.fill" : "heart")
          .font(.system(size: 28, weight: .semibold)).foregroundStyle(
            active ? PulseTheme.signalRed : PulseTheme.inverse
          )
          .symbolEffect(.bounce, value: active && !reduced)
          .frame(width: 64, height: 64).background(
            active ? PulseTheme.signalRed.opacity(0.12) : PulseTheme.ink, in: Circle()
          )
          .overlay {
            if !reduced {
              ForEach(0..<12, id: \.self) { i in
                Capsule().fill(
                  i.isMultiple(of: 2) ? PulseTheme.signalRed : PulseTheme.signalRed.opacity(0.55)
                )
                .frame(width: 4, height: 9)
                .offset(y: active ? -48 : -12).rotationEffect(.degrees(Double(i) * 30))
                .opacity(active ? 0 : 1)
                .animation(active ? .easeOut(duration: 0.48) : nil, value: active)
                .opacity(active ? 1 : 0)
              }
            }
          }
      }.buttonStyle(TouchStyle(scale: 0.79)).accessibilityLabel(active ? "Unlike" : "Like")
        .sensoryFeedback(.success, trigger: active) { !$0 && $1 }
      if let count {
        Text(count.wrappedValue.formatted()).font(.headline.monospacedDigit()).foregroundStyle(
          active ? PulseTheme.errorText : PulseTheme.ink
        ).contentTransition(
          .numericText())
      }
    }.pulseChange(active)
  }
}
