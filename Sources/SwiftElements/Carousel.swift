import SwiftUI

public struct Carousel<Content: View>: View {
  private let count: Int
  @Binding private var selection: Int
  private let content: (Int) -> Content
  public init(count: Int, selection: Binding<Int>, @ViewBuilder content: @escaping (Int) -> Content)
  {
    self.count = max(0, count)
    self._selection = selection
    self.content = content
  }
  public var body: some View {
    CardRail(count: count, selection: $selection, inset: 0.07, spacing: PulseTheme.Space.md) { i in
      content(i)

    }
  }
}
