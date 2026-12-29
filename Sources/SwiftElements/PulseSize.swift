import SwiftUI

/// Baseline metrics. Text and content may grow beyond the minimum height.
public enum PulseSize: String, Sendable, CaseIterable {
  case small, medium, large

  public var height: CGFloat {
    switch self {
    case .small: 36
    case .medium: 44
    case .large: 52
    }
  }
  public var radius: CGFloat {
    switch self {
    case .small: 12
    case .medium: 15
    case .large: 18
    }
  }
  public var inset: CGFloat {
    switch self {
    case .small: 14
    case .medium: 18
    case .large: 22
    }
  }
  public var icon: CGFloat {
    switch self {
    case .small: 16
    case .medium: 18
    case .large: 20
    }
  }
  public var pointSize: CGFloat {
    switch self {
    case .small: 14
    case .medium: 16
    case .large: 17
    }
  }
  public var shape: RoundedRectangle { RoundedRectangle(cornerRadius: radius, style: .continuous) }
  var native: ControlSize {
    switch self {
    case .small: .small
    case .medium: .regular
    case .large: .large
    }
  }
  var label: Font {
    .system(self == .small ? .subheadline : self == .medium ? .callout : .body, weight: .semibold)
  }
}

private struct PulseSizeKey: EnvironmentKey {
  static let defaultValue = PulseSize.medium
}
extension EnvironmentValues {
  public var pulseSize: PulseSize {
    get { self[PulseSizeKey.self] }
    set { self[PulseSizeKey.self] = newValue }
  }
}
extension View {
  public func pulseSize(_ size: PulseSize) -> some View {
    environment(\.pulseSize, size).controlSize(size.native)
  }
}

struct PulseFrame: ViewModifier {
  @Environment(\.pulseSize) var size
  @ScaledMetric(relativeTo: .body) var scale: CGFloat = 1
  func body(content: Content) -> some View {
    content.font(.system(size: size.pointSize * scale, weight: .semibold))
      .padding(.horizontal, size.inset)
      .padding(.vertical, (size.height - 28) / 4)
      .frame(minHeight: size.height)
  }
}
struct PulseSurface: ViewModifier {
  @Environment(\.pulseSize) var size
  @Environment(\.colorSchemeContrast) var contrast
  let fill: Color
  let foreground: Color
  func body(content: Content) -> some View {
    content.modifier(PulseFrame())
      .labelStyle(PulseLabel(symbol: foreground))
      .foregroundStyle(foreground)
      .background(fill, in: size.shape)
      .overlay(
        size.shape.strokeBorder(contrast == .increased ? foreground : PulseTheme.border)
          .allowsHitTesting(false)
      )
      .frame(minWidth: PulseTheme.target, minHeight: PulseTheme.target)
      .contentShape(Rectangle())
  }
}
