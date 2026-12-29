import SwiftUI

/// Leave title nil for the compact, noninteractive line used inside metric cards.
public struct SparklineView: View {
  private let scale: SeriesScale
  private let color: Color
  private let title: String?
  private let labels: [String]
  @State private var cursor: Int?

  public init(
    values: [Double], color: Color = PulseTheme.accent, title: String? = nil, labels: [String] = []
  ) {
    scale = SeriesScale(values, baseline: false)
    self.color = color
    self.title = title
    self.labels = labels
  }

  public var body: some View {
    if let start = scale.values.first {
      let last = scale.values.count - 1
      let i = min(last, max(0, cursor ?? last))
      let value = scale.values[i]
      if let title {
        VStack(spacing: 14) {
          HStack {
            VStack(alignment: .leading, spacing: 4) {
              Text(title).font(.subheadline).foregroundStyle(.secondary)
              Text(value.formatted()).font(.system(size: 29, weight: .semibold, design: .rounded))
                .monospacedDigit().contentTransition(.numericText())
            }
            Spacer()
            Button {
              cursor = nil
            } label: {
              if i == last, start != 0 {
                let rising = value >= start
                let color = rising ? PulseTheme.successText : PulseTheme.errorText
                HStack(spacing: 3) {
                  Image(systemName: rising ? "arrow.up.right" : "arrow.down.right")
                  Text(
                    abs((value - start) / start).formatted(.percent.precision(.fractionLength(1))))
                }.foregroundStyle(color).padding(.horizontal, 9).padding(.vertical, 6)
                  .background(color.opacity(0.10), in: Capsule())
              } else {
                Text(labels.indices.contains(i) ? labels[i] : "Sample \(i+1)")
                  .padding(.horizontal, 10).padding(.vertical, 6).navSurface(Capsule())
              }
            }.font(.caption.weight(.semibold)).buttonStyle(.plain)
              .accessibilityHint("Return to the latest value")
          }
          SeriesPlot(scale: scale, color: color, grid: false, cursor: i).frame(height: 88)
            .accessibilityElement(children: .ignore).accessibilityHidden(false)
            .accessibilityLabel("Trend").accessibilityValue(value.formatted())
            .modifier(
              SeriesProbe(
                count: last + 1, bars: false, cursor: Binding(get: { i }, set: { cursor = $0 })))
        }.frame(maxWidth: 360).pulseChange(i, motion: .smooth(duration: 0.14))
      } else {
        SeriesPlot(scale: scale, color: color, grid: false, cursor: last)
          .accessibilityElement(children: .ignore).accessibilityHidden(false)
          .accessibilityLabel("Trend").accessibilityValue(
            scale.values.map { $0.formatted() }.joined(separator: ", "))
      }
    } else {
      Text("No data").foregroundStyle(.secondary)
    }
  }
}
