import SwiftUI

public struct AnimatedCounter: View {
  private let odometer: Bool
  private let value: Double
  private let decimals: Int
  @State private var down = false
  @State private var shown = 0.0
  @Environment(\.pulseReducedMotion) private var reduced
  public init(_ value: Double, decimals: Int = 0, odometer: Bool = false) {
    self.value = value
    self.odometer = odometer
    self.decimals = max(0, min(8, decimals))
  }
  public var body: some View {
    let label = (shown.isFinite ? shown : 0).formatted(.number.precision(.fractionLength(decimals)))
    Group {
      if odometer && !reduced {
        let digits = Array(label.reversed())
        HStack(spacing: 0) {
          ForEach(Array((0..<label.count).reversed()), id: \.self) { i in
            let digit = digits[i]
            ZStack {
              Text(String(digit)).monospacedDigit().id(digit)
                .transition(
                  .asymmetric(
                    insertion: .move(edge: down ? .top : .bottom).combined(with: .opacity),
                    removal: .move(edge: down ? .bottom : .top).combined(with: .opacity)))
            }.clipped()
              .animation(
                .spring(duration: 0.46, bounce: 0.12).delay(Double(min(9, i)) * 0.035), value: digit
              )
          }
        }.accessibilityElement(children: .ignore).accessibilityLabel(label)
      } else {
        Text(label).monospacedDigit().contentTransition(.numericText(value: shown))
      }
    }
    .onChange(of: value, initial: true) {
      down = value < shown
      withAnimation(reduced ? nil : .spring(duration: 0.8, bounce: 0.12)) {
        shown = value.isFinite ? value : 0
      }
    }
  }
}
