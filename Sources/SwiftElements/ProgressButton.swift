import SwiftUI

public struct ProgressButton: View {
  @Environment(\.pulseSize) private var metrics
  private let title: String
  private let action: TransferWork

  private let labels: PulseActionLabels
  public init(
    _ title: String = "Upload",
    labels: PulseActionLabels = .init(working: "Uploading", success: "Uploaded"),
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
          Text(text).lineLimit(1).minimumScaleFactor(0.75)
          Spacer(minLength: 4)
        } else {
          Image(
            systemName: stage == .done
              ? "checkmark" : stage == .failed ? "arrow.clockwise" : "arrow.up"
          )
          .contentTransition(.symbolEffect(.replace))
        }
        Text(busy ? progress.formatted(.percent.precision(.fractionLength(0))) : text)
          .monospacedDigit().contentTransition(.numericText())
      }
      .frame(maxWidth: 180)
      .pulseSurface(stage.tone)
      .overlay {
        if busy {
          GeometryReader { geo in
            Rectangle().fill(
              LinearGradient(
                colors: [PulseTheme.deep.opacity(0.18), PulseTheme.accent.opacity(0.34)],
                startPoint: .leading, endPoint: .trailing)
            ).overlay(alignment: .trailing) { Rectangle().fill(PulseTheme.accent).frame(width: 2) }
              .frame(
                width: geo.size.width * progress
              )
              .pulseChange(progress, motion: PulseTheme.Motion.track)
          }.clipShape(metrics.shape)
        }
      }
      .accessibilityLabel(text)
      .accessibilityValue(busy ? progress.formatted(.percent) : "")
    }
  }
}
