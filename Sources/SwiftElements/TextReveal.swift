import SwiftUI

public struct TextReveal: View {
  private let text: String
  private let boundaries: [String.Index]
  public init(_ text: String) {
    self.text = text
    // Keep the original runs, including punctuation, repeated spaces and newlines.
    boundaries = text.split(whereSeparator: \.isWhitespace).map(\.endIndex)
  }

  public var body: some View {
    let duration = min(2.4, 0.49 + Double(boundaries.count) * 0.12)
    TextProgress(duration: duration) { phase in
      if phase >= 1 || boundaries.isEmpty {
        Text(verbatim: text)
      } else {
        let step = phase * Double(boundaries.count + 2)
        let index = Int(step)
        ZStack(alignment: .topLeading) {
          layer(from: 0, to: max(0, index - 2))
          ForEach(0..<3, id: \.self) { shift in
            let word = index - shift
            if boundaries.indices.contains(word) {
              let remaining = pow(1 - unit((step - Double(word)) / 3), 3)
              layer(from: word, to: word + 1).opacity(1 - remaining)
                .blur(radius: 9 * remaining).offset(y: 15 * remaining)
            }
          }
        }
      }
    }.id(text).spokenText(text)
  }

  private func layer(from: Int, to: Int) -> Text {
    let a = from == 0 ? text.startIndex : boundaries[from - 1]
    let b = to == 0 ? text.startIndex : boundaries[min(boundaries.count, to) - 1]
    var before = AttributedString(text[..<a])
    var after = AttributedString(text[b...])
    before.foregroundColor = .clear
    after.foregroundColor = .clear
    return Text(before + AttributedString(text[a..<b]) + after)
  }
}
