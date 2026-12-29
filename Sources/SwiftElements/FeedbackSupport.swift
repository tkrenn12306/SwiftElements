import SwiftUI

public enum PulseStatus: String, CaseIterable, Sendable {
  case busy, success, failure, info
  var icon: String {
    switch self {
    case .busy: "clock"
    case .success: "checkmark"
    case .failure: "exclamationmark"
    case .info: "info"
    }
  }
  var tint: Color {
    switch self {
    case .busy: PulseTheme.muted
    case .success: PulseTheme.success
    case .failure: PulseTheme.danger
    case .info: PulseTheme.accent
    }
  }
}
struct StatusMark: View {
  let status: PulseStatus
  let size: CGFloat
  @Environment(\.pulseReducedMotion) private var reduced
  var body: some View {
    Circle().fill(status.tint.gradient).frame(width: size, height: size).overlay {
      if status == .busy {
        ProgressView().tint(.white)
      } else {
        Image(systemName: status.icon).font(
          .system(size: size * 0.49, weight: .bold, design: .rounded)
        ).foregroundStyle(.white).contentTransition(.symbolEffect(.replace))
      }
    }.background(Circle().fill(status.tint.opacity(0.1)).padding(-size / 7))
      .symbolEffect(.bounce, value: reduced ? PulseStatus.info : status).accessibilityLabel(
        status.rawValue)
  }
}

extension View {
  @ViewBuilder public func pulseSkeleton(_ loading: Bool = true) -> some View {
    if loading {
      self.redacted(reason: .placeholder).hidden().overlay {
        SkeletonPaint().mask(self.redacted(reason: .placeholder))
      }.allowsHitTesting(false).accessibilityElement(children: .ignore).accessibilityLabel(
        "Loading")
    } else {
      self
    }
  }
}
private struct SkeletonPaint: View {
  @Environment(\.pulseReducedMotion) private var reduced
  var body: some View {
    TimelineView(.animation(minimumInterval: 1 / 30, paused: reduced)) { timeline in
      let x =
        timeline.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1.55) / 1.55
        * 2 - 0.5
      LinearGradient(
        colors: [PulseTheme.raised, PulseTheme.ink.opacity(0.16), PulseTheme.raised],
        startPoint: .init(x: x - 0.3, y: 0), endPoint: .init(x: x + 0.3, y: 0.2))
    }
  }
}
