import SwiftUI

public struct PulseGauge: View {
  private let title: String
  private let value: Double
  private let target: Double

  public init(title: String, value: Double, target: Double = 1) {
    self.title = title
    self.value = value
    self.target = target
  }
  public var body: some View {
    let fraction = target > 0 ? max(0, min(1, value / target)) : 0
    ZStack {
      ForEach(0..<2, id: \.self) { i in
        Circle().trim(from: 0, to: 0.75 * (i == 0 ? 1 : fraction)).stroke(
          i == 0 ? PulseTheme.raised : PulseTheme.accent,
          style: .init(lineWidth: 15, lineCap: .round)
        ).rotationEffect(.degrees(135))
      }
      ForEach(0...20, id: \.self) { i in
        Capsule().fill(PulseTheme.muted).frame(width: 1.5, height: i % 5 == 0 ? 8 : 4).offset(
          y: -69
        ).rotationEffect(.degrees(-135 + Double(i) * 13.5))
      }
      VStack {
        Text(value.formatted(.number.precision(.fractionLength(0)))).font(
          .largeTitle.bold().monospacedDigit()
        ).contentTransition(.numericText(value: value))
        Text(title).font(PulseTheme.TypeScale.caption).foregroundStyle(.secondary)
      }
      Text("Goal \(target.formatted())").font(PulseTheme.TypeScale.eyebrow).offset(y: 75)
    }.frame(width: 180, height: 180).padding(10).pulseChange(value).accessibilityElement(
      children: .combine)
  }
}
