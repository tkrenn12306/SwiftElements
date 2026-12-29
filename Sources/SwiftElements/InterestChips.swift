import SwiftUI

public struct InterestChips: View {
  private let options: [String]
  @Binding private var selection: Set<String>

  public init(options: [String], selection: Binding<Set<String>>) {
    self.options = options
    self._selection = selection
  }
  public var body: some View {
    WordRows(gap: 8, leading: 8) {
      ForEach(options, id: \.self) { item in
        let on = selection.contains(item)
        Button {
          if on { selection.remove(item) } else { selection.insert(item) }
        } label: {
          HStack(spacing: 6) {
            Image(systemName: on ? "checkmark" : "plus").font(.caption.bold()).contentTransition(
              .symbolEffect(.replace))
            Text(item)
          }.inputPill(on)
        }.buttonStyle(TouchStyle()).accessibilityAddTraits(on ? .isSelected : [])
      }
    }.pulseChange(selection).sensoryFeedback(.selection, trigger: selection)
  }
}
