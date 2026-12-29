import SwiftUI

public struct ActionButton: View {
  @Environment(\.pulseSize) private var metrics
  @Environment(\.layoutDirection) private var direction
  private let role: ButtonRole?
  private var tone: PulseTone { role == .destructive ? .danger : .neutral }
  private let title: String
  private let action: () -> Void
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var taps = 0
  public init(_ title: String = "Continue", role: ButtonRole? = nil, action: @escaping () -> Void) {
    self.title = title
    self.role = role
    self.action = action
  }

  public var body: some View {
    Button(role: role) {
      taps += 1
      action()
    } label: {
      HStack(spacing: metrics.inset) {
        Text(title)
        Image(systemName: role == .destructive ? "trash" : "arrow.forward")
          .foregroundStyle(tone.foreground).frame(width: metrics.icon + 8, height: metrics.icon + 8)
          .background(tone.foreground.opacity(0.14), in: Circle()).overlay(
            Circle().strokeBorder(tone.foreground.opacity(0.14))
          )
          .keyframeAnimator(initialValue: CGFloat.zero, trigger: taps) {
            [reduced, direction] view, x in
            view.offset(x: reduced ? 0 : direction == .rightToLeft ? -x : x)
          } keyframes: { _ in
            LinearKeyframe(-2, duration: 0.055)
            LinearKeyframe(5, duration: 0.1)
            SpringKeyframe(0, duration: 0.36, spring: .bouncy)
          }
      }.padding(.trailing, -metrics.inset / 2).pulseSurface(tone)
    }.buttonStyle(TouchStyle()).sensoryFeedback(.impact(weight: .light), trigger: taps)
  }
}
