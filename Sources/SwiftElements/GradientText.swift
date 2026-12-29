import SwiftUI

public struct GradientText: View {
  @Environment(\.colorSchemeContrast) private var contrast
  private let text: String

  private let colors: [Color]
  public init(
    _ text: String,
    colors: [Color] = [
      PulseTheme.link, PulseTheme.accent, Color(red: 0.22, green: 0.72, blue: 0.97),
      PulseTheme.accent, PulseTheme.link,
    ]
  ) {
    self.text = text
    self.colors = colors.isEmpty ? [PulseTheme.ink] : colors
  }
  public var body: some View {
    if contrast == .increased {
      Text(text).foregroundStyle(PulseTheme.ink)
    } else {
      Cycle(seconds: 5.2) { phase in
        let t = 0.48 * sin(phase * 2 * .pi)
        Text(text).foregroundStyle(
          LinearGradient(
            colors: colors, startPoint: .init(x: t - 0.45, y: 0), endPoint: .init(x: 1.45 + t, y: 1)
          ))
      }
    }
  }
}
