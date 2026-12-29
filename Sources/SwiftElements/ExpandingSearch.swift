import SwiftUI

public struct ExpandingSearch: View {
  @Binding private var text: String
  private let onSearch: (String) -> Void
  @FocusState private var focused: Bool
  @State private var expanded = false
  public init(text: Binding<String>, onSearch: @escaping (String) -> Void = { _ in }) {
    self._text = text
    self.onSearch = onSearch
  }
  public var body: some View {
    HStack(spacing: 6) {
      if expanded {
        TextField("Search", text: $text).focused($focused).padding(.leading, PulseTheme.Space.lg)
          .submitLabel(
            .search
          )
          .onSubmit {
            onSearch(text)
            expanded = false
          }.transition(.blurReplace)
      }
      FieldIcon(expanded ? "xmark" : "magnifyingglass", expanded ? "Close" : "Search") {
        expanded.toggle()
      }
    }.padding(5).background(PulseTheme.panel, in: Capsule()).overlay(
      Capsule().strokeBorder(focused ? PulseTheme.accent : PulseTheme.border)
    ).shadow(color: .black.opacity(0.09), radius: 6, y: 3).pulseChange(expanded)
      .task(id: expanded) {
        if expanded {
          await Task.yield()
          focused = true
        }
      }
  }
}
