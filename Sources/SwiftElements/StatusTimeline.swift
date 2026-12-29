import SwiftUI

public struct StatusTimeline: View {
  private let details: [String]
  private let stages: [String]
  private let current: Int
  @Environment(\.pulseReducedMotion) private var reduced
  public init(stages: [String], current: Int, details: [String] = []) {
    self.details = details
    self.stages = stages
    self.current = current
  }
  public var body: some View {
    VStack(spacing: 0) {
      ForEach(stages.indices, id: \.self) { i in
        let color =
          i < current ? PulseTheme.success : i == current ? PulseTheme.accent : PulseTheme.muted
        HStack(spacing: 14) {
          ZStack {
            Rectangle().fill(i <= current ? color : PulseTheme.border).frame(width: 2, height: 32)
              .offset(y: -16).opacity(i == 0 ? 0 : 1)
            Rectangle().fill(i < current ? color : PulseTheme.border).frame(width: 2, height: 32)
              .offset(y: 16).opacity(i == stages.count - 1 ? 0 : 1)
            Circle().fill(PulseTheme.panel).frame(width: 24)
            Image(
              systemName: i < current
                ? "checkmark.circle.fill" : i == current ? "circle.inset.filled" : "circle"
            ).foregroundStyle(color).font(.title3).contentTransition(.symbolEffect(.replace))
              .symbolEffect(.pulse, isActive: i == current && !reduced)
          }.frame(width: 28, height: 62)
          VStack(alignment: .leading, spacing: 4) {
            Text(stages[i]).font(.subheadline.weight(i == current ? .bold : .medium))
              .foregroundStyle(
                i > current ? PulseTheme.muted : PulseTheme.ink)
            if details.indices.contains(i) {
              Text(details[i]).font(.caption).foregroundStyle(PulseTheme.muted)
            }
          }
          Spacer()
        }.accessibilityElement(children: .combine).accessibilityValue(
          i < current ? "Completed" : i == current ? "Current" : "Upcoming")
      }
    }.pulseChange(current)
  }
}
