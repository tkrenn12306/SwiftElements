import SwiftUI

public struct StickySectionList<Item: Hashable, Content: View>: View {
  private let items: [Item]
  private let section: (Item) -> String
  private let content: (Item) -> Content

  public init(
    items: [Item], section: @escaping (Item) -> String,
    @ViewBuilder content: @escaping (Item) -> Content
  ) {
    self.items = items
    self.section = section
    self.content = content
  }
  public var body: some View {
    let groups = Dictionary(grouping: items, by: section)
    ScrollView {
      LazyVStack(spacing: 6, pinnedViews: .sectionHeaders) {
        ForEach(groups.keys.sorted(), id: \.self) { key in
          Section {
            ForEach(groups[key] ?? [], id: \.self) { item in content(item) }
          } header: {
            Text(key).font(.caption.bold()).tracking(1).foregroundStyle(PulseTheme.link).padding(10)
              .frame(
                maxWidth: .infinity, alignment: .leading
              ).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 12))
          }
        }
      }
    }
  }
}
