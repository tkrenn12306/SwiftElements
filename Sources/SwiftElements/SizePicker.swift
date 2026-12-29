import SwiftUI

public struct SizePicker: View {
  private let options: [String]
  @Binding private var selection: String
  private let unavailable: Set<String>

  public init(options: [String], selection: Binding<String>, unavailable: Set<String> = []) {
    self.options = options
    self._selection = selection
    self.unavailable = unavailable
  }
  @Namespace private var selectionMotion
  public var body: some View {
    LazyVGrid(
      columns: [GridItem(.adaptive(minimum: 47), spacing: PulseTheme.Space.sm)],
      spacing: PulseTheme.Space.sm
    ) {
      ForEach(options, id: \.self) { size in
        Button {
          selection = size
        } label: {
          Text(size).font(PulseTheme.TypeScale.action).strikethrough(unavailable.contains(size))
            .frame(maxWidth: .infinity, minHeight: 48).foregroundStyle(
              selection == size ? PulseTheme.inverse : PulseTheme.ink
            )
            .background {
              if selection == size {
                PulseTheme.shape.fill(PulseTheme.ink).matchedGeometryEffect(
                  id: "size", in: selectionMotion)
              }
            }.background(PulseTheme.panel, in: PulseTheme.shape).overlay(
              PulseTheme.shape.strokeBorder(PulseTheme.border))
        }.buttonStyle(TouchStyle()).disabled(unavailable.contains(size)).accessibilityAddTraits(
          selection == size ? .isSelected : [])
      }
    }.pulseChange(selection).sensoryFeedback(.selection, trigger: selection)
  }
}
