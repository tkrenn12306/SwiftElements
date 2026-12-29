import SwiftUI

public struct EmailField: View {
  @Binding private var text: String
  private let domains: [String]
  @FocusState private var focused: Bool
  public init(
    text: Binding<String>, domains: [String] = ["gmail.com", "icloud.com", "outlook.com"]
  ) {
    self._text = text
    self.domains = domains
  }
  public var body: some View {
    let pieces = text.components(separatedBy: "@")
    let suffix = pieces.count == 2 ? pieces[1].lowercased() : ""
    let valid =
      text.range(of: #"^[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+$"#, options: .regularExpression) != nil
    let suggestions = domains.filter { $0.hasPrefix(suffix) && $0 != suffix }.map {
      pieces[0] + "@" + $0
    }
    VStack(alignment: .leading) {
      HStack {
        Image(systemName: "envelope").fieldGlyph()
        TextField("Email address", text: $text).focused($focused).keyboardType(.emailAddress)
          .textContentType(.emailAddress).autocorrectionDisabled().textInputAutocapitalization(
            .never)
        if valid { Image(systemName: "checkmark.circle.fill").foregroundStyle(PulseTheme.success) }
      }.inputFrame(focused, invalid: !text.isEmpty && !valid && !focused)
      if focused && !pieces[0].isEmpty && !valid && pieces.count <= 2 && !suggestions.isEmpty {
        FieldChoices(items: suggestions) {
          text = $0
          focused = false
        }
      }
      if !focused && !text.isEmpty && !valid {
        Text("Enter a valid email address").font(PulseTheme.TypeScale.caption).foregroundStyle(
          PulseTheme.errorText)
      }
    }.pulseChange(valid)
  }
}
