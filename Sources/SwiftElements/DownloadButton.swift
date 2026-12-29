import SwiftUI

public struct DownloadButton: View {
  private let title: String
  private let action: TransferWork

  private let labels: PulseActionLabels
  public init(
    _ title: String = "Download",
    labels: PulseActionLabels = .init(working: "Downloading", success: "Saved"),
    action: @escaping TransferWork
  ) {
    self.labels = labels
    self.title = title
    self.action = action
  }

  public var body: some View {
    OperationControl(run: action) { stage, progress in
      let busy = stage == .busy
      let text = stage.label(title, labels.working, labels.success, retry: labels.retry)
      HStack(spacing: PulseTheme.gap) {
        if busy {
          ZStack {
            Circle().stroke(PulseTheme.accent.opacity(0.22), lineWidth: 3)
            Image(systemName: "arrow.down").font(.system(size: 10, weight: .bold)).foregroundStyle(
              PulseTheme.inverse)
            Circle().trim(from: 0, to: progress).stroke(
              PulseTheme.accent, style: .init(lineWidth: 3, lineCap: .round)
            )
            .rotationEffect(.degrees(-90)).pulseChange(progress, motion: PulseTheme.Motion.track)
          }.frame(width: 24, height: 24)
        } else {
          Image(
            systemName: stage == .done
              ? "checkmark" : stage == .failed ? "arrow.clockwise" : "arrow.down.to.line"
          )
          .contentTransition(.symbolEffect(.replace))
        }
        Text(busy ? progress.formatted(.percent.precision(.fractionLength(0))) : text)
          .monospacedDigit().contentTransition(.numericText())
      }
      .frame(minWidth: 96)
      .pulseSurface(stage.tone).pulseChange(progress, motion: PulseTheme.Motion.track)
      .accessibilityLabel(text)
      .accessibilityValue(busy ? progress.formatted(.percent) : "")
    }
  }
}
