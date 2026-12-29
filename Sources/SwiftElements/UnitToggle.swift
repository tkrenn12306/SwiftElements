import SwiftUI

public struct UnitToggle: View {
  @Binding private var value: Double
  @Binding private var metric: Bool
  private let kind: MeasurementKind

  public init(value: Binding<Double>, metric: Binding<Bool>, kind: MeasurementKind = .length) {
    self._value = value
    self._metric = metric
    self.kind = kind
  }
  public var body: some View {
    HStack {
      Text(kind.display(value, metric: metric).formatted(.number.precision(.fractionLength(0...2))))
        .font(.title.bold().monospacedDigit()).contentTransition(.numericText())
      Spacer()
      Picker("Unit", selection: $metric) {
        Text(kind.symbol(true)).tag(true)
        Text(kind.symbol(false)).tag(false)
      }.pickerStyle(.segmented).frame(maxWidth: 145)
    }.padding(16).fieldPanel().pulseChange(metric).sensoryFeedback(.selection, trigger: metric)
  }
}
/// Values are always stored in centimetres or kilograms.
public enum MeasurementKind: Sendable {
  case length, weight
  func symbol(_ metric: Bool) -> String {
    self == .length ? (metric ? "cm" : "in") : (metric ? "kg" : "lb")
  }
  private var factor: Double { self == .length ? 2.54 : 0.45359237 }
  func display(_ value: Double, metric: Bool) -> Double { metric ? value : value / factor }
  func storage(_ value: Double, metric: Bool) -> Double { metric ? value : value * factor }
}
