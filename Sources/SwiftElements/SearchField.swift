import SwiftUI

public struct SearchField: View {
  @Binding private var text: String
  private let placeholder: String
  private let onSearch: (String) -> Void
  private let onFilter: (() -> Void)?
  @FocusState private var focused: Bool
  public init(
    text: Binding<String>, placeholder: String = "Search",
    onSearch: @escaping (String) -> Void = { _ in }, onFilter: (() -> Void)? = nil
  ) {
    self._text = text
    self.placeholder = placeholder
    self.onSearch = onSearch
    self.onFilter = onFilter
  }
  public var body: some View {
    HStack(spacing: PulseTheme.Space.xs) {
      Image(systemName: "magnifyingglass").foregroundStyle(PulseTheme.muted).padding(.trailing, 6)
      TextField(placeholder, text: $text).focused($focused).submitLabel(.search).onSubmit {
        onSearch(text)
      }
      if !text.isEmpty { FieldIcon("xmark.circle.fill", "Clear") { text = "" } }
      if let onFilter { FieldIcon("slider.horizontal.3", "Filters", action: onFilter) }
    }.inputFrame(focused)
  }
}
