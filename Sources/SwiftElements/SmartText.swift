import SwiftUI

public struct SmartText: View {
  private let text: String

  private let onToken: (String) -> Void
  public init(_ text: String, onToken: @escaping (String) -> Void = { _ in }) {
    self.text = text
    self.onToken = onToken
  }
  public var body: some View {
    Text(linked).tint(PulseTheme.link)
      .environment(
        \.openURL,
        OpenURLAction { url in
          if url.scheme == "pulse-token" {
            onToken(url.lastPathComponent)
            return .handled
          }
          return .systemAction
        })
  }
  private var linked: AttributedString {
    let source = text as NSString
    let all = NSRange(location: 0, length: source.length)
    let detector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
    var links = (detector?.matches(in: text, range: all) ?? []).compactMap {
      match -> (NSRange, URL)? in
      guard let url = match.url else { return nil }
      return (match.range, url)
    }
    let tags = try? NSRegularExpression(pattern: #"(?<![\p{L}\p{M}\p{N}_])[@#][\p{L}\p{M}\p{N}_]+"#)
    for match in tags?.matches(in: text, range: all) ?? [] {
      if links.contains(where: { NSIntersectionRange($0.0, match.range).length > 0 }) { continue }
      let token = source.substring(with: match.range)
      if let url = URL(string: "pulse-token://local")?.appendingPathComponent(token) {
        links.append((match.range, url))
      }
    }
    var output = AttributedString()
    var cursor = 0
    for (range, url) in links.sorted(by: { $0.0.location < $1.0.location }) {
      output.append(
        AttributedString(
          source.substring(with: NSRange(location: cursor, length: range.location - cursor))))
      var part = AttributedString(source.substring(with: range))
      part.link = url
      part.inlinePresentationIntent = .stronglyEmphasized
      if url.scheme != "pulse-token" { part.underlineStyle = .single }
      output.append(part)
      cursor = NSMaxRange(range)
    }
    output.append(AttributedString(source.substring(from: cursor)))
    return output
  }
}
