import SwiftUI

extension View {
  func pulseChange<T: Equatable>(_ value: T, motion: Animation = PulseTheme.Motion.change)
    -> some View
  {
    modifier(PulseChange(value: value, motion: motion))
  }

  func navSurface<S: InsettableShape>(_ shape: S) -> some View {
    modifier(PulseGlass(shape: shape))
  }
}

private struct PulseChange<T: Equatable>: ViewModifier {
  let value: T
  let motion: Animation
  @Environment(\.pulseReducedMotion) var reduced
  func body(content: Content) -> some View {
    content.animation(reduced ? nil : motion, value: value)
  }
}

private struct PulseGlass<S: InsettableShape>: ViewModifier {
  let shape: S
  @Environment(\.accessibilityReduceTransparency) var opaque
  @Environment(\.colorSchemeContrast) var contrast
  func body(content: Content) -> some View {
    if opaque || contrast == .increased {
      content.background(PulseTheme.panel, in: shape).overlay(shape.strokeBorder(PulseTheme.border))
    } else if #available(iOS 26, *) {
      content.glassEffect(.regular, in: shape)
    } else {
      content.background(.regularMaterial, in: shape).overlay(shape.strokeBorder(PulseTheme.border))
    }
  }
}

private struct ReduceMotionKey: EnvironmentKey {
  static let defaultValue = false
}
extension EnvironmentValues {
  var pulseReducedMotion: Bool {
    get { accessibilityReduceMotion || self[ReduceMotionKey.self] }
    set { self[ReduceMotionKey.self] = newValue }
  }
}
extension View {
  /// Adds a local motion preference. The system preference always wins.
  public func pulseReduceMotion(_ reduce: Bool = true) -> some View {
    environment(\.pulseReducedMotion, reduce)
  }
}
