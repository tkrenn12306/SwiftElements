import SwiftUI

public struct SwatchPicker: View {
  private let colors: [Color]
  @Binding private var selection: Int
  private let names: [String]
  @Namespace private var namespace
  public init(colors: [Color], selection: Binding<Int>, names: [String] = []) {
    self.colors = colors
    self._selection = selection
    self.names = names
  }
  public var body: some View {
    WordRows(gap: 5, leading: 8) {
      ForEach(colors.indices, id: \.self) { i in
        Button {
          selection = i
        } label: {
          Circle().fill(colors[i].gradient).shadow(
            color: colors[i].opacity(selection == i ? 0.26 : 0), radius: 6, y: 3
          ).frame(width: 36, height: 36).overlay(
            Circle().strokeBorder(PulseTheme.border)
          ).padding(PulseTheme.Space.xs)
            .overlay {
              if selection == i {
                Circle().strokeBorder(PulseTheme.ink, lineWidth: 2).matchedGeometryEffect(
                  id: "swatch", in: namespace)
              }
            }
        }.buttonStyle(TouchStyle()).accessibilityLabel(
          names.indices.contains(i) ? names[i] : "Color \(i+1)"
        ).accessibilityAddTraits(selection == i ? .isSelected : [])
      }
    }.pulseChange(selection).sensoryFeedback(.selection, trigger: selection)
  }
}
