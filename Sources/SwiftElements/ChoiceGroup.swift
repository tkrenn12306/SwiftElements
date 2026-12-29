import SwiftUI

public struct ChoiceGroup: View {
  private let options: [String]
  @Binding private var selection: Set<String>
  private let multiple: Bool

  public init(options: [String], selection: Binding<Set<String>>, multiple: Bool = false) {
    self.options = options
    self._selection = selection
    self.multiple = multiple
  }
  public var body: some View {
    VStack(spacing: 6) {
      ForEach(options, id: \.self) { item in
        let on = selection.contains(item)
        Button {
          if !multiple {
            selection = [item]
          } else if on {
            selection.remove(item)
          } else {
            selection.insert(item)
          }
        } label: {
          HStack {
            Image(
              systemName: multiple
                ? (on ? "checkmark.square.fill" : "square")
                : (on ? "largecircle.fill.circle" : "circle")
            )
            .foregroundStyle(on ? PulseTheme.accent : PulseTheme.muted).contentTransition(
              .symbolEffect(.replace))
            Text(item).font(.callout.weight(on ? .semibold : .regular))
            Spacer()
          }.frame(minHeight: 52).padding(.horizontal, 14)
            .background(
              on ? PulseTheme.accent.opacity(0.075) : PulseTheme.panel, in: PulseTheme.shape
            )
            .overlay(
              PulseTheme.shape.strokeBorder(
                on ? PulseTheme.accent : PulseTheme.border, lineWidth: on ? 1.5 : 1)
            ).contentShape(Rectangle())
        }.buttonStyle(TouchStyle(scale: 0.98)).accessibilityAddTraits(on ? .isSelected : [])
      }
    }.pulseChange(selection).sensoryFeedback(.selection, trigger: selection)
  }
}
