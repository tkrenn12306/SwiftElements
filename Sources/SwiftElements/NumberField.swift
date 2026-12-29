import SwiftUI

public struct NumberField: View {
  @Binding private var value: Int
  private let bounds: ClosedRange<Int>
  @FocusState private var focused: Bool
  public init(value: Binding<Int>, bounds: ClosedRange<Int> = 0...999) {
    self._value = value
    self.bounds = bounds
  }
  public var body: some View {
    HStack {
      FieldIcon("minus", "Decrease") { if value > bounds.lowerBound { value -= 1 } }.disabled(
        value <= bounds.lowerBound)
      TextField(
        "Number",
        value: Binding(
          get: { value }, set: { value = min(bounds.upperBound, max(bounds.lowerBound, $0)) }),
        format: .number.grouping(.never)
      ).keyboardType(.numbersAndPunctuation).multilineTextAlignment(.center).font(
        .title3.bold().monospacedDigit()
      ).focused($focused)
      FieldIcon("plus", "Increase") { if value < bounds.upperBound { value += 1 } }.disabled(
        value >= bounds.upperBound)
    }.inputFrame(focused).sensoryFeedback(.selection, trigger: value)
  }
}
