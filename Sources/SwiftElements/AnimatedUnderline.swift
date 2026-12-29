import SwiftUI

public struct AnimatedUnderline: View {
  private let text: String

  private let word: String
  public init(_ text: String, word: String) {
    self.text = text
    self.word = word
  }
  public var body: some View {
    let words = text.split(whereSeparator: \.isWhitespace)
    let target = word.trimmingCharacters(in: .whitespacesAndNewlines)
    TextProgress(duration: 0.95) { p in
      WordRows(gap: 6, leading: 9) {
        ForEach(words.indices, id: \.self) { i in
          let token = String(words[i])
          Text(token).overlay(alignment: .bottom) {
            if !target.isEmpty
              && token.trimmingCharacters(in: .punctuationCharacters)
                .localizedCaseInsensitiveCompare(
                  target) == .orderedSame
            {
              UnderlineStroke().fill(PulseTheme.accent).frame(height: 10)
                .mask {
                  GeometryReader { geo in
                    Rectangle().frame(width: geo.size.width * (1 - pow(1 - p, 3)))
                  }
                }.offset(y: 8)
            }
          }
        }
      }
    }.id([text, word]).padding(.bottom, 5).spokenText(text)
  }
}

private struct UnderlineStroke: Shape {
  func path(in r: CGRect) -> Path {
    var path = Path()
    path.move(to: .init(x: 0, y: r.maxY))
    path.addQuadCurve(to: .init(x: r.maxX, y: r.midY), control: .init(x: r.midX, y: -3))
    path.addQuadCurve(
      to: .init(x: r.width * 0.68, y: r.midY + 0.9),
      control: .init(x: r.width * 0.93, y: r.midY + 1.6))
    path.addQuadCurve(
      to: .init(x: 2, y: r.maxY), control: .init(x: r.width * 0.26, y: r.midY + 2.6))
    path.closeSubpath()
    path.move(to: .init(x: r.width * 0.23, y: r.maxY))
    path.addQuadCurve(
      to: .init(x: r.maxX, y: r.maxY - 1), control: .init(x: r.width * 0.72, y: r.midY))
    path.addQuadCurve(
      to: .init(x: r.width * 0.23, y: r.maxY), control: .init(x: r.width * 0.53, y: r.maxY - 0.8))
    return path
  }
}
