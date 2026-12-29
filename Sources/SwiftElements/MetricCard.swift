import SwiftUI

public struct MetricCard: View {
  private let title: String
  private let amount: Double
  private let trend: Double
  private let samples: [Double]
  @Environment(\.pulseReducedMotion) private var reduced
  public init(title: String, amount: Double, trend: Double, samples: [Double]) {
    self.title = title
    self.amount = amount
    self.trend = trend
    self.samples = samples
  }
  public var body: some View {
    Card {
      VStack(alignment: .leading, spacing: 14) {
        HStack {
          Text(title).font(.subheadline.weight(.medium)).foregroundStyle(PulseTheme.muted)
          Spacer()
          Label(
            abs(trend).formatted(.percent.precision(.fractionLength(1))),
            systemImage: trend >= 0 ? "arrow.up.right" : "arrow.down.right"
          )
          .font(PulseTheme.TypeScale.eyebrow).foregroundStyle(
            trend >= 0 ? PulseTheme.success : PulseTheme.danger
          ).padding(.horizontal, 9).padding(.vertical, 5).background(
            (trend >= 0 ? PulseTheme.success : PulseTheme.danger).opacity(0.10), in: Capsule())
        }
        Text(amount.formatted()).font(.largeTitle.bold()).tracking(-1.3).monospacedDigit()
          .contentTransition(
            .numericText(value: amount))
        if samples.count > 1 {
          SparklineView(values: samples).frame(height: 64)
            .accessibilityHidden(true)
        }
      }
    }.pulseChange(amount)
  }
}
