import SwiftUI

public struct SplitBar: View {
  private let parts: MetricParts
  @Binding private var selection: Int
  private let title: String

  public init(items: [PulseMetric], selection: Binding<Int>, title: String = "Breakdown") {
    parts = MetricParts(items)
    _selection = selection
    self.title = title
  }

  public var body: some View {
    if parts.total > 0 {
      let current = min(max(0, selection), parts.items.count - 1)
      VStack(spacing: 14) {
        HStack {
          Text(title).font(.subheadline.weight(.semibold))
          Spacer()
          Text("Total").foregroundStyle(.secondary)
          Text(parts.total.formatted()).monospacedDigit().contentTransition(.numericText())
        }.font(.subheadline)
        GeometryReader { geo in
          let width = max(1, geo.size.width)
          ZStack(alignment: .leading) {
            ForEach(parts.items.indices, id: \.self) { i in
              let color = seriesColor(i)
              let w = width * parts.share(i)
              let chip = max(0, w - min(w * 0.14, 2))
              let active = current == i
              RoundedRectangle(cornerRadius: 4)
                .fill(color.opacity(active ? 0.42 : 0.21))
                .overlay(alignment: .trailing) { color.frame(width: min(3, chip)) }
                .overlay {
                  if chip > 46 {
                    Text(parts.share(i).formatted(.percent.precision(.fractionLength(0...1))))
                      .font(.caption.weight(.semibold)).monospacedDigit().lineLimit(1)
                      .minimumScaleFactor(0.75)
                  }
                }
                .frame(width: chip).clipShape(.rect(cornerRadius: 4))
                .offset(x: width * parts.edges[i])
            }
          }.frame(width: width, alignment: .leading).clipShape(.rect(cornerRadius: 13))
            .contentShape(Rectangle())
            .gesture(
              DragGesture(minimumDistance: 0).onChanged {
                selection = parts.pick($0.location.x / width)
              }
            )
            .accessibilityHidden(true)
        }.frame(height: 46)
        HStack {
          Circle().fill(seriesColor(current)).frame(width: 8, height: 8)
          Text(parts.items[current].name)
          Spacer()
          Text(parts.items[current].magnitude.formatted()).monospacedDigit().contentTransition(
            .numericText())
        }.font(.subheadline.weight(.medium))
        MetricLegend(parts: parts, selection: $selection)
      }.frame(maxWidth: 360).pulseChange(current).pulseChange(parts.items)
        .sensoryFeedback(.selection, trigger: current)
    } else {
      Text("No data").foregroundStyle(.secondary)
    }
  }
}
