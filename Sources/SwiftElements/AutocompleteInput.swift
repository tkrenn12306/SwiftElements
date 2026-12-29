import SwiftUI

public struct AutocompleteInput: View {
  @Binding private var text: String
  private let options: [String]
  private let placeholder: String
  @FocusState private var focused: Bool
  public init(text: Binding<String>, options: [String], placeholder: String = "Search") {
    self._text = text
    self.options = options
    self.placeholder = placeholder
  }
  public var body: some View {
    let items = options.filter {
      !text.isEmpty && $0.localizedCaseInsensitiveContains(text) && $0 != text
    }
    VStack {
      HStack {
        Image(systemName: "magnifyingglass").fieldGlyph()
        TextField(placeholder, text: $text).focused($focused)
      }.inputFrame(focused)
      if focused && !items.isEmpty {
        FieldChoices(items: items) {
          text = $0
          focused = false
        }
      }
    }.pulseChange(items)
  }
}
