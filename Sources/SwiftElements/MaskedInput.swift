import SwiftUI

public struct MaskedInput: View {
  @Binding private var text: String
  private let pattern: String
  @FocusState private var focused: Bool
  public init(text: Binding<String>, pattern: String) {
    self._text = text
    self.pattern = pattern
  }
  public var body: some View {
    TextField(pattern, text: Binding(get: { text }, set: { text = format($0) })).focused($focused)
      .monospaced().autocorrectionDisabled().textInputAutocapitalization(.characters).inputFrame(
        focused
      ).accessibilityHint("Format " + pattern)
  }
  private func format(_ value: String) -> String {
    var chars = value[...]
    var output = ""
    var literal = ""
    for token in pattern {
      if !["#", "A", "*"].contains(token) {
        literal.append(token)
        if chars.first == token { chars.removeFirst() }
        continue
      }
      while let ch = chars.popFirst() {
        if (token == "#" && ch.isNumber) || (token == "A" && ch.isLetter)
          || (token == "*" && (ch.isLetter || ch.isNumber))
        {
          output += literal + String(ch)
          literal = ""
          break
        }
      }
    }
    return output
  }
}
