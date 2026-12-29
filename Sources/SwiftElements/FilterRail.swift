import SwiftUI

public struct FilterRail: View {
  private let options: [String]
  @Binding private var selection: String
  @Namespace private var namespace
  public init(options: [String], selection: Binding<String>) {
    self.options = options
    self._selection = selection
  }
  @Environment(\.pulseReducedMotion) private var reduced
  public var body: some View {
    ScrollViewReader { reader in
      ScrollView(.horizontal) {
        HStack(spacing: PulseTheme.Space.sm) {
          ForEach(options, id: \.self) { item in
            Button {
              selection = item
            } label: {
              Text(item).font(PulseTheme.TypeScale.action).padding(.horizontal, PulseTheme.Space.lg)
                .frame(
                  height: 44
                )
                .foregroundStyle(selection == item ? PulseTheme.inverse : PulseTheme.ink)
                .background {
                  if selection == item {
                    Capsule().fill(PulseTheme.ink).matchedGeometryEffect(id: "chip", in: namespace)
                  }
                }
                .contentShape(Capsule())
            }.buttonStyle(TouchStyle()).accessibilityAddTraits(item == selection ? .isSelected : [])
          }
        }.padding(PulseTheme.Space.xs).background(PulseTheme.raised, in: Capsule()).pulseChange(
          selection)
      }.scrollIndicators(.hidden).onChange(of: selection) {
        withAnimation(reduced ? nil : PulseTheme.Motion.change) {
          reader.scrollTo(selection, anchor: .center)
        }
      }
    }
  }
}
