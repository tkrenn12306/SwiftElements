import SwiftUI

public struct TextShimmer: View {
  @Environment(\.colorSchemeContrast) private var contrast
  private let text: String

  public init(_ text: String) {
    self.text = text
  }
  public var body: some View {
    if contrast == .increased {
      Text(text).foregroundStyle(PulseTheme.ink)
    } else {
      Cycle(seconds: 2.5) { t in
        let x = t * 2 - 0.5
        Text(text).foregroundStyle(PulseTheme.muted)
          .overlay {
            LinearGradient(
              colors: [.clear, PulseTheme.ink, PulseTheme.link, PulseTheme.ink, .clear],
              startPoint: .init(x: x - 0.32, y: 0.4),
              endPoint: .init(x: x + 0.32, y: 0.6)
            )
            .mask(Text(text)).allowsHitTesting(false).accessibilityHidden(true)
          }
      }
    }
  }
}
