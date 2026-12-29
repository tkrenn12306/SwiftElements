import SwiftUI

public struct PulseMetric: Hashable, Sendable {
  public var name: String
  public var value: Double
  public var detail: String?
  public init(_ name: String, _ value: Double, detail: String? = nil) {
    self.name = name
    self.value = value
    self.detail = detail
  }
  var magnitude: Double { value.isFinite ? max(0, value) : 0 }
}

func seriesColor(_ index: Int) -> Color {
  let palette: [Color] = [
    PulseTheme.accent, Color(red: 0.53, green: 0.40, blue: 0.96),
    Color(red: 0.01, green: 0.68, blue: 0.55), Color(red: 1, green: 0.62, blue: 0.20),
    Color(red: 0.95, green: 0.33, blue: 0.50), Color.gray,
  ]
  return palette[index % palette.count]
}

/// Shared cumulative boundaries keep the hit testing and visual segments aligned.
struct MetricParts {
  let items: [PulseMetric]
  let total: Double
  let edges: [Double]
  init(_ items: [PulseMetric]) {
    self.items = items
    let values = items.map(\.magnitude)
    total = values.reduce(0, +)
    let scale = values.max() ?? 0
    var sums = [0.0]
    for v in values { sums.append((sums.last ?? 0) + (scale > 0 ? v / scale : 0)) }
    let end = sums.last ?? 0
    edges = sums.map { end > 0 ? $0 / end : 0 }
  }
  func share(_ i: Int) -> Double { edges[i + 1] - edges[i] }
  func pick(_ fraction: Double) -> Int {
    (edges.firstIndex { $0 > min(1.0.nextDown, max(0, fraction)) } ?? 1) - 1
  }
}

struct MetricLegend: View {
  let parts: MetricParts
  @Binding var selection: Int
  var body: some View {
    LazyVGrid(columns: [.init(.adaptive(minimum: 128), spacing: 6)], spacing: 4) {
      ForEach(parts.items.indices, id: \.self) { i in
        let color = seriesColor(i)
        Button {
          selection = i
        } label: {
          HStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 3).fill(color).frame(width: 9, height: 9)
            Text(parts.items[i].name).lineLimit(1)
            Spacer(minLength: 0)
            Text(parts.share(i).formatted(.percent.precision(.fractionLength(0...1))))
              .monospacedDigit().contentTransition(.numericText()).foregroundStyle(.secondary)
          }.font(.system(size: 12, weight: .medium)).minimumScaleFactor(0.78)
            .padding(.horizontal, 9).frame(minHeight: 40)
            .background(color.opacity(selection == i ? 0.11 : 0), in: .rect(cornerRadius: 12))
            .contentShape(Rectangle())
        }.buttonStyle(.plain).accessibilityAddTraits(selection == i ? .isSelected : [])
      }
    }
  }
}
