import SwiftUI

/// The Swift Elements primary action for an ordinary SwiftUI Button.
public struct PulseButtonStyle: ButtonStyle {
  private let tone: PulseTone?
  public init() { tone = nil }
  init(tone: PulseTone) { self.tone = tone }
  @Environment(\.isEnabled) private var enabled
  @Environment(\.pulseReducedMotion) private var reduced

  public func makeBody(configuration: Configuration) -> some View {
    configuration.label.pulseSurface(
      tone ?? (configuration.role == .destructive ? .danger : .neutral)
    )
    .opacity(enabled ? configuration.isPressed ? 0.82 : 1 : 0.5)
    .scaleEffect(configuration.isPressed && !reduced ? 0.973 : 1)
    .pulseChange(
      configuration.isPressed,
      motion: configuration.isPressed ? PulseTheme.Motion.press : PulseTheme.Motion.release)
  }
}
