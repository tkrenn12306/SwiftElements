import SwiftUI

public struct RecordButton: View {
  public enum Status { case stopped, recording, paused }

  @State private var status = Status.stopped
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var began = Date()
  @State private var elapsed: TimeInterval = 0
  private let changed: (Status) -> Void

  public init(changed: @escaping (Status) -> Void) { self.changed = changed }

  private func set(_ next: Status) {
    if next == .recording { began = Date() }
    if next == .paused { elapsed += Date().timeIntervalSince(began) }
    if next == .stopped { elapsed = 0 }
    status = next
    changed(next)
  }

  public var body: some View {
    HStack(spacing: PulseTheme.Space.lg) {
      Button {
        set(status == .stopped ? .recording : .stopped)
      } label: {
        RoundedRectangle(cornerRadius: status == .stopped ? 26 : 8)
          .fill(status == .stopped ? PulseTheme.ink : PulseTheme.signalRed).frame(
            width: status == .stopped ? 52 : 28, height: status == .stopped ? 52 : 28
          )
          .frame(width: 64, height: 64)
          .overlay(
            Circle().strokeBorder(
              status == .stopped ? PulseTheme.ink : PulseTheme.signalRed, lineWidth: 3)
          )
          .background {
            if status == .recording && !reduced {
              Cycle(seconds: 1.35) { t in
                Circle().stroke(PulseTheme.signalRed.opacity(1 - t), lineWidth: 3).scaleEffect(
                  1 + t * 0.45)
              }
            }
          }
      }.accessibilityLabel(status == .stopped ? "Record" : "Stop")
      if status != .stopped {
        TimelineView(.periodic(from: began, by: 1)) { now in
          let total = Int(
            elapsed + (status == .recording ? max(0, now.date.timeIntervalSince(began)) : 0))
          Text(String(format: "%02d:%02d", total / 60, total % 60)).font(
            .headline.monospacedDigit()
          ).foregroundStyle(status == .paused ? PulseTheme.muted : PulseTheme.errorText)
        }
        Button {
          set(status == .paused ? .recording : .paused)
        } label: {
          Image(systemName: status == .paused ? "play.fill" : "pause.fill")
            .tileIcon().pulseOption()
        }.accessibilityLabel(status == .paused ? "Resume" : "Pause").transition(.scale)
      }
    }.buttonStyle(TouchStyle()).pulseChange(status).sensoryFeedback(.selection, trigger: status)
  }
}
