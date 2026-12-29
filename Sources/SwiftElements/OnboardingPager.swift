import SwiftUI

public struct OnboardingPager<Content: View>: View {
  private let count: Int
  @Binding private var selection: Int
  private let onFinish: () -> Void
  private let content: (Int) -> Content
  @Environment(\.pulseReducedMotion) private var reduced
  public init(
    count: Int, selection: Binding<Int>, onFinish: @escaping () -> Void,
    @ViewBuilder content: @escaping (Int) -> Content
  ) {
    self.count = count
    _selection = selection
    self.onFinish = onFinish
    self.content = content
  }
  public var body: some View {
    if count > 0 {
      let current = max(0, min(count - 1, selection))
      VStack(spacing: 14) {
        TabView(selection: $selection) {
          ForEach(0..<count, id: \.self) { i in content(i).tag(i) }
        }.tabViewStyle(.page(indexDisplayMode: .never))
        HStack {
          PageDots(count: count, selection: $selection)
          Spacer(minLength: 4)
          Button {
            if current < count - 1 {
              withAnimation(reduced ? nil : PulseTheme.Motion.change) { selection = current + 1 }
            } else {
              onFinish()
            }
          } label: {
            HStack(spacing: 8) {
              Text(current == count - 1 ? "Finish" : "Next").lineLimit(1).minimumScaleFactor(0.78)
              Image(systemName: current == count - 1 ? "checkmark" : "arrow.forward")
                .contentTransition(.symbolEffect(.replace))
            }.elementAction()
          }.buttonStyle(TouchStyle())
        }
      }.onChange(of: count, initial: true) { selection = min(count - 1, max(0, selection)) }
    }
  }
}
