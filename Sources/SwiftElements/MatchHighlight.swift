import SwiftUI

public struct MatchHighlight: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  private let query: String
  public init(_ text: String, query: String) {
    self.text = text
    self.query = query
  }
  public var body: some View {
    ZStack { Text(highlighted).id(query).transition(.opacity) }
      .animation(reduced ? nil : .easeInOut(duration: 0.24), value: query)
  }
  private var highlighted: AttributedString {
    var result = AttributedString(text)
    guard !query.isEmpty else { return result }
    var start = result.startIndex
    while start < result.endIndex,
      let range = result[start...].range(
        of: query, options: [.caseInsensitive, .diacriticInsensitive])
    {
      guard range.upperBound > start else { break }
      result[range].backgroundColor = PulseTheme.accent.opacity(0.17)
      result[range].foregroundColor = PulseTheme.link
      result[range].inlinePresentationIntent = .stronglyEmphasized
      start = range.upperBound
    }
    return result
  }
}
