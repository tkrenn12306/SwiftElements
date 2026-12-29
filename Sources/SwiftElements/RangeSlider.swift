import SwiftUI

public struct RangeSlider: View {
  @Binding private var range: ClosedRange<Double>
  private let bounds: ClosedRange<Double>
  @State private var active: Bool?
  public init(range: Binding<ClosedRange<Double>>, bounds: ClosedRange<Double> = 0...100) {
    self._range = range
    self.bounds = bounds
  }
  public var body: some View {
    VStack {
      HStack {
        Text(range.lowerBound.formatted(.number.precision(.fractionLength(1))))
        Spacer()
        Text(range.upperBound.formatted(.number.precision(.fractionLength(1))))
      }.font(.title3.bold().monospacedDigit()).contentTransition(.numericText())
      GeometryReader { geo in
        let width = max(1, geo.size.width - 44)
        let span = max(Double.ulpOfOne, bounds.upperBound - bounds.lowerBound)
        let left = unit((range.lowerBound - bounds.lowerBound) / span) * width
        let right = unit((range.upperBound - bounds.lowerBound) / span) * width
        ZStack(alignment: .leading) {
          Capsule().fill(PulseTheme.raised).frame(width: width, height: 7).offset(x: 22)
          Capsule().fill(PulseTheme.accent).frame(width: max(0, right - left), height: 7).offset(
            x: left + 22)
          ForEach([false, true], id: \.self) { upper in
            Circle().fill(.white).frame(width: 28, height: 28).shadow(
              color: .black.opacity(0.22), radius: 4, y: 2
            )
            .overlay(Circle().fill(PulseTheme.accent).frame(width: 8, height: 8))
            .scaleEffect(active == upper ? 1.18 : 1).frame(
              width: PulseTheme.target, height: PulseTheme.target
            )
            .offset(x: upper ? right : left)
            .accessibilityElement().accessibilityLabel(upper ? "Maximum" : "Minimum")
            .accessibilityValue((upper ? range.upperBound : range.lowerBound).formatted())
            .accessibilityAdjustableAction { d in
              change(
                upper,
                (upper ? range.upperBound : range.lowerBound)
                  + (d == .increment ? span / 50 : -span / 50))
            }
          }
        }.frame(width: geo.size.width, alignment: .leading).contentShape(Rectangle()).gesture(
          DragGesture(minimumDistance: 0).onChanged { v in
            let x = v.location.x - 22
            if active == nil { active = x > (left + right) / 2 || (right == left && left == 0) }
            change(active ?? false, bounds.lowerBound + unit(x / width) * span)
          }.onEnded { _ in active = nil })
      }.frame(height: 44)
    }.padding(18).fieldPanel().pulseChange(active)
  }
  private func change(_ upper: Bool, _ proposed: Double) {
    let low = min(bounds.upperBound, max(bounds.lowerBound, range.lowerBound))
    let high = min(bounds.upperBound, max(bounds.lowerBound, range.upperBound))
    if upper {
      range = low...min(bounds.upperBound, max(low, proposed))
    } else {
      range = min(high, max(bounds.lowerBound, proposed))...high
    }
  }
}
