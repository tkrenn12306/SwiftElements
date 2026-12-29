import SwiftUI

struct PulseRing: View {
  let value: Double?
  @Environment(\.pulseSize) private var size
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var entered = false
  var body: some View {
    let diameter = size.height + 44
    let stroke = diameter * 0.095
    ZStack {
      Circle().stroke(PulseTheme.raised, lineWidth: stroke)
      if let value {
        Circle().trim(from: 0, to: entered || reduced ? value : 0)
          .stroke(
            (value == 1 ? PulseTheme.success : PulseTheme.accent).gradient,
            style: .init(lineWidth: stroke, lineCap: .round)
          )
          .rotationEffect(.degrees(-90))
        Text(value.formatted(.percent.precision(.fractionLength(0))))
          .font(.headline.monospacedDigit()).lineLimit(1).minimumScaleFactor(0.6)
          .padding(8).contentTransition(.numericText())
      } else {
        ProgressView()
      }
    }.frame(width: diameter, height: diameter).padding(stroke / 2)
      .onAppear { entered = true }
      .pulseChange(entered, motion: .smooth(duration: 0.65)).pulseChange(value)
  }
}
