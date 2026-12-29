import SwiftUI

public struct BlurText: View {
  private let text: String

  private let duration: Double
  public init(_ text: String, duration: Double = 1.2) {
    self.text = text
    self.duration = duration.isFinite ? max(0, duration) : 1.2
  }
  public var body: some View {
    TextProgress(duration: duration) { t in
      Text(text).opacity(1 - pow(1 - t, 3)).blur(radius: 14 * pow(1 - t, 2.4)).scaleEffect(
        1 + 0.075 * pow(1 - t, 2))
    }.id(text).spokenText(text)
  }
}
