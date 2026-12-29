import SwiftUI

public struct ReorderList<Item: Hashable, Content: View>: View {
  @Binding private var items: [Item]
  private let content: (Item) -> Content

  public init(items: Binding<[Item]>, @ViewBuilder content: @escaping (Item) -> Content) {
    self._items = items
    self.content = content
  }
  public var body: some View {
    List {
      ForEach(items, id: \.self) { item in
        content(item).frame(minHeight: PulseTheme.target).listRowInsets(
          EdgeInsets(top: PulseTheme.Space.xs, leading: 0, bottom: PulseTheme.Space.xs, trailing: 0)
        )
        .listRowSeparator(.hidden).contentShape(Rectangle()).listRowBackground(Color.clear)
      }
      .onMove { from, to in items.move(fromOffsets: from, toOffset: to) }
    }.scrollIndicators(.hidden).listStyle(.plain).environment(\.editMode, .constant(.active))
      .scrollContentBackground(.hidden)
      .sensoryFeedback(.selection, trigger: items)
  }
}
