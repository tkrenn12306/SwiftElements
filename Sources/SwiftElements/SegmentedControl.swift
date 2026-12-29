import SwiftUI

public struct SegmentedControl: View {
  private let titles: [String]
  @Binding private var selection: Int
  @Namespace private var lens
  @GestureState private var hovered: Int?
  @Environment(\.layoutDirection) private var layout
  @Environment(\.isEnabled) private var enabled
  @State private var width: CGFloat = 1
  public init(titles: [String], selection: Binding<Int>) {
    self.titles = titles
    _selection = selection
  }
  private func index(_ x: CGFloat) -> Int {
    let n = max(0, min(titles.count - 1, Int(x / max(width, 1) * CGFloat(titles.count))))
    return layout == .rightToLeft ? titles.count - n - 1 : n
  }
  public var body: some View {
    if !titles.isEmpty {
      let active = hovered ?? max(0, min(selection, titles.count - 1))
      HStack(spacing: 0) {
        ForEach(titles.indices, id: \.self) { i in
          Button {
            selection = i
          } label: {
            Text(titles[i]).font(.subheadline.weight(.semibold)).lineLimit(1).minimumScaleFactor(
              0.75
            )
            .frame(maxWidth: .infinity, minHeight: 44)
            .foregroundStyle(i == active ? PulseTheme.ink : PulseTheme.muted)
            .background {
              if i == active {
                RoundedRectangle(cornerRadius: 13).fill(PulseTheme.panel)
                  .overlay(RoundedRectangle(cornerRadius: 13).strokeBorder(PulseTheme.border))
                  .shadow(color: .black.opacity(0.09), radius: 3, y: 2)
                  .matchedGeometryEffect(id: "tab", in: lens)
              }
            }.contentShape(Rectangle())
          }.buttonStyle(TouchStyle()).accessibilityAddTraits(i == active ? .isSelected : [])
        }
      }.onGeometryChange(for: CGFloat.self) {
        $0.size.width
      } action: {
        width = $0
      }
      .highPriorityGesture(
        DragGesture(minimumDistance: 6).updating($hovered) { v, s, _ in
          if enabled && abs(v.translation.width) > abs(v.translation.height) {
            s = index(v.location.x)
          }
        }.onEnded { v in
          if enabled && abs(v.translation.width) > abs(v.translation.height) {
            selection = index(v.location.x)
          }
        }
      )
      .padding(4).background(PulseTheme.raised, in: RoundedRectangle(cornerRadius: 17))
      .pulseChange(active).sensoryFeedback(.selection, trigger: active)
    }
  }
}
