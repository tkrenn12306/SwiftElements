import SwiftUI

public struct MultiSelectList<Item: Hashable, Content: View>: View {
  private let items: [Item]
  @Binding private var selection: Set<Item>
  private let content: (Item) -> Content
  @State private var editing = false
  public init(
    items: [Item], selection: Binding<Set<Item>>, @ViewBuilder content: @escaping (Item) -> Content
  ) {
    self.items = items
    self._selection = selection
    self.content = content
  }
  public var body: some View {
    VStack {
      HStack {
        Text("\(selection.intersection(items).count) selected").font(
          .subheadline.weight(.semibold).monospacedDigit()
        ).contentTransition(.numericText())
        Spacer()
        Button(editing ? "Done" : "Select") { editing.toggle() }.font(PulseTheme.TypeScale.action)
          .frame(minHeight: PulseTheme.target).foregroundStyle(PulseTheme.link)
      }
      ForEach(items, id: \.self) { item in
        HStack {
          if editing {
            Button {
              toggle(item)
            } label: {
              Image(systemName: selection.contains(item) ? "checkmark.circle.fill" : "circle")
                .font(.title3).foregroundStyle(
                  selection.contains(item) ? PulseTheme.accent : PulseTheme.muted
                ).tileIcon(44)
            }.accessibilityLabel(selection.contains(item) ? "Deselect" : "Select")
              .accessibilityAddTraits(
                selection.contains(item) ? .isSelected : []
              ).transition(.move(edge: .leading).combined(with: .opacity))
          }
          content(item).contentShape(Rectangle()).onTapGesture { if editing { toggle(item) } }
        }
      }
    }.clipped().sensoryFeedback(.selection, trigger: selection.count).pulseChange(editing)
      .pulseChange(selection)
  }
  private func toggle(_ i: Item) {
    if selection.contains(i) { selection.remove(i) } else { selection.insert(i) }
  }
}
