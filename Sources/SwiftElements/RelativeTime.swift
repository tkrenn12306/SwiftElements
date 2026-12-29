import SwiftUI

public struct RelativeTime: View {
  private let date: Date
  @Environment(\.locale) private var locale

  public init(_ date: Date) { self.date = date }

  public var body: some View {
    TimelineView(.periodic(from: .now, by: abs(date.timeIntervalSinceNow) > 3600 ? 60 : 1)) {
      frame in
      let label = relative(to: frame.date)
      Text(label).monospacedDigit().contentTransition(.numericText()).pulseChange(label)
        .accessibilityHint(date.formatted(date: .complete, time: .shortened))
    }
  }
  private func relative(to now: Date) -> String {
    let formatter = RelativeDateTimeFormatter()
    formatter.locale = locale
    formatter.unitsStyle = .abbreviated
    return formatter.localizedString(for: date, relativeTo: now)
  }
}
