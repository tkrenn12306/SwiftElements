import SwiftUI

public struct RadioCards<Content: View>: View {
  private let count: Int
  @Binding private var selection: Int
  private let content: (Int) -> Content
  @Environment(\.pulseReducedMotion) private var reduced
  private var current: Int { max(0, min(count - 1, selection)) }

  public init(count: Int, selection: Binding<Int>, @ViewBuilder content: @escaping (Int) -> Content)
  {
    self.count = max(0, count)
    self._selection = selection
    self.content = content
  }
  public var body: some View {
    VStack(spacing: 10) {
      ForEach(0..<count, id: \.self) { i in
        Button {
          selection = i
        } label: {
          HStack {
            content(i)
            Spacer()
            Image(systemName: current == i ? "checkmark.circle.fill" : "circle")
              .foregroundStyle(current == i ? PulseTheme.accent : PulseTheme.muted)
              .contentTransition(.symbolEffect(.replace)).font(.title3)
          }.padding(17).background(current == i ? PulseTheme.accent.opacity(0.065) : .clear)
            .cardShell().overlay(
              PulseTheme.cardShape.strokeBorder(
                current == i ? PulseTheme.accent : Color.clear, lineWidth: 1.5))
        }.buttonStyle(TouchStyle(scale: 0.985)).accessibilityAddTraits(
          current == i ? .isSelected : [])
      }
    }.pulseChange(current).sensoryFeedback(
      .selection, trigger: selection)
  }
}
