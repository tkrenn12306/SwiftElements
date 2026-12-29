import SwiftUI

public struct ExpandableRow<LabelContent: View, Detail: View>: View {
  @Binding private var expanded: Bool
  private let label: LabelContent
  private let detail: Detail

  public init(
    expanded: Binding<Bool>, @ViewBuilder label: () -> LabelContent,
    @ViewBuilder detail: () -> Detail
  ) {
    self._expanded = expanded
    self.label = label()
    self.detail = detail()
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Button {
        expanded.toggle()
      } label: {
        HStack {
          label
          Spacer()
          Image(systemName: "chevron.down").font(.caption.bold()).rotationEffect(
            .degrees(expanded ? 180 : 0)
          ).frame(
            width: 30, height: 30
          ).background(PulseTheme.raised, in: Circle())
        }.frame(minHeight: 48).contentShape(Rectangle())
      }.buttonStyle(TouchStyle()).accessibilityValue(expanded ? "Expanded" : "Collapsed")
      if expanded {
        Divider()
        detail.padding(.vertical, PulseTheme.Space.md).transition(
          .opacity.combined(with: .move(edge: .top)))
      }
    }.clipped().elementPanel(14).pulseChange(expanded)
  }
}
