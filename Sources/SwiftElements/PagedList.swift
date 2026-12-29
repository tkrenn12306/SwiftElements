import SwiftUI

public struct PagedList<Item: Hashable, Content: View>: View {
  private let loadPage: @MainActor (Int) async throws -> [Item]
  private let content: (Item) -> Content
  @State private var items: [Item] = []
  @State private var page = 0
  @State private var finished = false
  @State private var failed = false
  public init(
    loadPage: @escaping @MainActor (Int) async throws -> [Item],
    @ViewBuilder content: @escaping (Item) -> Content
  ) {
    self.loadPage = loadPage
    self.content = content
  }
  public var body: some View {
    ScrollView {
      LazyVStack(spacing: PulseTheme.Space.sm) {
        ForEach(items, id: \.self) { item in content(item) }
        if failed {
          Button {
            failed = false
          } label: {
            Label("Try again", systemImage: "arrow.clockwise").elementAction(secondary: true)
          }.buttonStyle(TouchStyle())
        } else if finished {
          Text(items.isEmpty ? "No items" : "End of list").font(PulseTheme.TypeScale.caption)
            .foregroundStyle(
              .secondary)
        } else {
          ProgressView("Loading more").controlSize(.small).font(.caption).tint(PulseTheme.accent)
            .padding(10).id(page).task(id: page) { await fetch() }
        }
      }
    }
  }
  private func fetch() async {
    do {
      let batch = try await loadPage(page)
      try Task.checkCancellation()
      var known = Set(items)
      let new = batch.filter { known.insert($0).inserted }
      if new.isEmpty {
        finished = true
      } else {
        items += new
        page += 1
      }
    } catch { if !Task.isCancelled { failed = true } }
  }
}
