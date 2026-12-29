import SwiftUI

public struct TypewriterText: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  private let rate: Double
  private let letters: [Character]
  public init(_ text: String, charactersPerSecond: Double = 16) {
    self.text = text
    self.rate = max(1, charactersPerSecond)
    self.letters = Array(text)
  }
  public var body: some View {
    TextProgress(duration: Double(letters.count) / rate) { t in
      let count = min(letters.count, Int(Double(letters.count) * t))
      TimelineView(.periodic(from: .now, by: 0.55)) { frame in
        let cursor =
          !reduced
          && (count < letters.count
            || Int(frame.date.timeIntervalSinceReferenceDate / 0.55).isMultiple(of: 2))
        let run = AttributedString(String(letters.prefix(count)))
        let line: AttributedString = {
          var caret = AttributedString("▏")
          caret.foregroundColor = cursor ? PulseTheme.accent : .clear
          return run + caret
        }()
        Text(line).frame(
          maxWidth: .infinity, alignment: .leading)
      }
    }.id(text).spokenText(text)
  }
}
