import SwiftUI

/// Collapses long snippets without changing the source placed on the pasteboard.
public struct CodeBlock: View {
  private let code: String
  private let language: String
  private let filename: String?
  private let maxLines: Int?
  @State private var copied = false
  @State private var expanded = false
  @Environment(\.colorScheme) private var scheme

  public init(
    code: String, language: String = "Swift", filename: String? = nil, maxLines: Int? = nil
  ) {
    self.code = code
    self.language = language
    self.filename = filename
    self.maxLines = maxLines.map { max(1, $0) }
  }

  // Lex one line at a time so that indentation survives both selection and wrapping.
  private static let tokens = try? NSRegularExpression(
    pattern: #"//.*|"(?:\\.|[^"\\])*"|\b(?:[0-9]+(?:\.[0-9]+)?|[A-Za-z_][A-Za-z_0-9]*)\b"#)
  private static let words: Set<String> = [
    "import", "func", "let", "var", "struct", "enum", "class", "return", "if", "else", "case",
    "for", "in", "some", "private", "public", "true", "false", "nil", "await", "async", "try",
    "throw", "guard", "self", "switch", "const", "function",
  ]
  private func styled(_ line: String) -> AttributedString {
    var value = AttributedString(line)
    let dark = scheme == .dark
    for match in Self.tokens?.matches(in: line, range: NSRange(line.startIndex..., in: line)) ?? []
    {
      guard let range = Range(match.range, in: line),
        let start = AttributedString.Index(range.lowerBound, within: value),
        let end = AttributedString.Index(range.upperBound, within: value)
      else { continue }
      let word = String(line[range])
      let color: Color
      if word.hasPrefix("//") {
        color = PulseTheme.muted
      } else if word.hasPrefix("\"") {
        color = PulseTheme.successText
      } else if Self.words.contains(word) {
        color =
          dark ? Color(red: 0.81, green: 0.67, blue: 1) : Color(red: 0.45, green: 0.18, blue: 0.76)
      } else if word.first?.isNumber == true {
        color = dark ? .orange : .brown
      } else if word.first?.isUppercase == true || line[range.upperBound...].first == "(" {
        color = PulseTheme.link
      } else {
        continue
      }
      value[start..<end].foregroundColor = color
    }
    return value
  }
  private func highlighted(_ lines: ArraySlice<String>) -> AttributedString {
    var output = AttributedString()
    for i in lines.indices {
      if i != lines.startIndex { output.append(AttributedString("\n")) }
      output.append(styled(lines[i]))
    }
    return output
  }
  public var body: some View {
    let lines = code.components(separatedBy: "\n")
    let limit = maxLines ?? lines.count
    VStack(spacing: 0) {
      HStack(spacing: 7) {
        Image(systemName: "chevron.left.forwardslash.chevron.right").foregroundStyle(
          PulseTheme.link)
        Text(filename ?? language).font(.system(.footnote, weight: .medium)).lineLimit(1)
          .truncationMode(.middle)
        Spacer(minLength: 4)
        Button {
          UIPasteboard.general.string = code
          copied = true
        } label: {
          Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
            .font(.caption.weight(.medium)).frame(minHeight: 44).fixedSize(
              horizontal: true, vertical: false
            )
            .foregroundStyle(copied ? PulseTheme.successText : PulseTheme.muted)
        }.buttonStyle(TouchStyle())
      }.padding(.horizontal, 14)
      Divider()
      ScrollView(.horizontal) {
        HStack(alignment: .top, spacing: 12) {
          let count = expanded ? lines.count : min(limit, lines.count)
          Text((1...count).map(String.init).joined(separator: "\n")).multilineTextAlignment(
            .trailing
          )
          .foregroundStyle(PulseTheme.muted).opacity(0.7).accessibilityHidden(true)
          Text(highlighted(lines.prefix(count))).textSelection(.enabled)
        }.font(.system(.caption, design: .monospaced)).lineSpacing(6).fixedSize().padding(14)
      }.background(PulseTheme.ink.opacity(0.023))
      if limit < lines.count {
        Divider()
        Button {
          expanded.toggle()
        } label: {
          HStack {
            Text(expanded ? "Show less" : "Show all \(lines.count) lines")
            Image(systemName: "chevron.down").rotationEffect(.degrees(expanded ? 180 : 0))
          }.font(.caption.weight(.medium)).foregroundStyle(PulseTheme.muted).frame(
            maxWidth: .infinity, minHeight: 44)
        }.buttonStyle(TouchStyle()).accessibilityValue(expanded ? "Expanded" : "Collapsed")
      }
    }.clipShape(.rect(cornerRadius: 16))
      .background(PulseTheme.panel, in: .rect(cornerRadius: 16))
      .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(PulseTheme.border))
      .pulseChange(expanded).sensoryFeedback(.success, trigger: copied) { !$0 && $1 }
      .onChange(of: code) { copied = false }
      .onChange(of: filename) { expanded = false }
      .task(id: copied) {
        if copied {
          do {
            try await Task.sleep(for: .seconds(1.6))
            copied = false
          } catch {}
        }
      }
  }
}
