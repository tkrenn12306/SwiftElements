import SwiftUI

/// Shared visual vocabulary for controls and their host surfaces.
public enum PulseTheme {
  // All blue shades come from this one sRGB value.
  private static let rgb = (45.0, 125.0, 255.0)
  public static let accent = shade(0)
  // Solid status surfaces use white labels in both appearances.
  public static let success = Color(.sRGB, red: 0.02, green: 0.47, blue: 0.27)
  public static let danger = Color(.sRGB, red: 0.83, green: 0.14, blue: 0.18)
  public static let signalRed = Color(.sRGB, red: 0.96, green: 0.2, blue: 0.24)
  public static let light = shade(0.55)
  public static let deep = shade(-0.34)
  public static let midnight = shade(-0.77)

  private static func shade(_ amount: Double) -> Color {
    func channel(_ value: Double) -> Double {
      value / 255 * (1 - abs(amount)) + max(0, amount)
    }
    return Color(.sRGB, red: channel(rgb.0), green: channel(rgb.1), blue: channel(rgb.2))
  }

  private static func neutral(_ day: CGFloat, _ night: CGFloat) -> Color {
    Color(
      uiColor: UIColor { traits in
        UIColor(white: traits.userInterfaceStyle == .dark ? night : day, alpha: 1)
      })
  }

  public static let canvas = neutral(0.962, 0.043)
  public static let panel = neutral(1, 0.098)
  public static let raised = neutral(0.927, 0.153)
  public static let ink = neutral(0, 1)
  public static let inverse = neutral(1, 0)
  public static let muted = neutral(0.34, 0.72)
  public static let border = Color(
    uiColor: UIColor { traits in
      UIColor(
        white: traits.userInterfaceStyle == .dark ? 1 : 0,
        alpha: traits.accessibilityContrast == .high ? 0.58 : 0.105)
    })
  public static let link = Color(
    uiColor: UIColor { traits in
      traits.userInterfaceStyle == .dark
        ? UIColor(red: 0.48, green: 0.72, blue: 1, alpha: 1)
        : UIColor(red: 0.06, green: 0.31, blue: 0.74, alpha: 1)
    })
  public static let errorText = Color(
    uiColor: UIColor { traits in
      traits.userInterfaceStyle == .dark
        ? UIColor(red: 1, green: 0.52, blue: 0.52, alpha: 1)
        : UIColor(red: 0.73, green: 0.08, blue: 0.13, alpha: 1)
    })
  public static let successText = Color(
    uiColor: UIColor { traits in
      traits.userInterfaceStyle == .dark
        ? UIColor(red: 0.36, green: 0.87, blue: 0.62, alpha: 1)
        : UIColor(red: 0, green: 0.39, blue: 0.22, alpha: 1)
    })
  public static let sheetRadius: CGFloat = 30
  public static let target: CGFloat = 44
  public enum TypeScale {
    public static let heading = Font.system(.title2, weight: .bold)
    public static let title = Font.system(.headline, weight: .semibold)
    public static let action = Font.system(.subheadline, weight: .semibold)
    public static let detail = Font.system(.subheadline)
    public static let caption = Font.system(.caption)
    public static let eyebrow = Font.system(.caption, weight: .semibold)
    public static let metric = Font.system(.title, design: .rounded, weight: .bold)
      .monospacedDigit()
  }
  public enum Space {
    public static let xs: CGFloat = 4
    public static let sm: CGFloat = 8
    public static let md: CGFloat = 12
    public static let lg: CGFloat = 16
    public static let xl: CGFloat = 20
    public static let xxl: CGFloat = 24
  }
  public static let label = Font.system(.body, design: .default, weight: .semibold)
  public static let height: CGFloat = PulseSize.large.height
  public static let inset: CGFloat = PulseSize.large.inset
  public static let gap: CGFloat = 10
  public static let radius: CGFloat = PulseSize.large.radius
  public static var shape: RoundedRectangle {
    RoundedRectangle(cornerRadius: radius, style: .continuous)
  }

  public enum Motion {
    public static let press = Animation.smooth(duration: 0.12)
    public static let release = Animation.spring(duration: 0.36, bounce: 0.26)
    public static let change = Animation.spring(duration: 0.4, bounce: 0.18)
    public static let expand = Animation.spring(duration: 0.44, bounce: 0.26)
    public static let track = Animation.linear(duration: 0.16)
    public static let stretch = Animation.spring(duration: 0.16, bounce: 0)
    public static let rebound = Animation.spring(duration: 0.54, bounce: 0.45)
  }
}

enum PulseTone {
  case neutral, success, danger

  var fill: Color {
    switch self {
    case .neutral: PulseTheme.ink
    case .success: PulseTheme.success
    case .danger: PulseTheme.danger
    }
  }

  var foreground: Color { self == .neutral ? PulseTheme.inverse : .white }
}

struct PulseLabel: LabelStyle {
  @Environment(\.pulseSize) private var size
  @ScaledMetric(relativeTo: .body) private var scale: CGFloat = 1
  init(symbol: Color = PulseTheme.inverse) { self.symbol = symbol }
  var symbol: Color = PulseTheme.inverse

  func makeBody(configuration: Configuration) -> some View {
    HStack(spacing: PulseTheme.gap) {
      configuration.icon.font(.system(size: size.icon * scale, weight: .medium)).foregroundStyle(
        symbol)
      configuration.title
    }
  }
}

extension View {
  func pulseFrame() -> some View {
    modifier(PulseFrame())
  }

  func pulseSurface(_ tone: PulseTone = .neutral) -> some View {
    modifier(PulseSurface(fill: tone.fill, foreground: tone.foreground))
  }

  func pulseOption() -> some View {
    foregroundStyle(PulseTheme.inverse)
      .background(PulseTheme.ink, in: Circle())
      .overlay(Circle().strokeBorder(PulseTheme.border))
  }
}
