import SwiftUI

public struct LoadingButton: View {
  private let title: String
  private let action: ButtonWork

  private let labels: PulseActionLabels
  public init(
    _ title: String = "Sync now",
    labels: PulseActionLabels = .init(working: "Syncing", success: "Synced"),
    action: @escaping ButtonWork
  ) {
    self.labels = labels
    self.title = title
    self.action = action
  }

  public var body: some View {
    OperationControl(run: { _ in try await action() }) { stage, progress in
      let busy = stage == .busy
      let text = stage.label(title, labels.working, labels.success, retry: labels.retry)
      HStack(spacing: PulseTheme.gap) {
        if busy {
          Cycle(seconds: 0.95) { phase in
            HStack(spacing: 3) {
              ForEach(0..<3, id: \.self) { i in
                let level = sin(phase * 2 * .pi - Double(i) * 1.3)
                Circle().fill(PulseTheme.inverse).frame(width: 5, height: 5)
                  .opacity(0.7 + 0.3 * level).offset(y: level * 2.6)
              }
            }
          }
        } else {
          Image(
            systemName: stage == .done
              ? "checkmark" : stage == .failed ? "arrow.clockwise" : "arrow.triangle.2.circlepath"
          )
          .contentTransition(.symbolEffect(.replace))
        }
        Text(text).id(text).transition(.blurReplace)
      }
      .pulseSurface(stage.tone)
      .accessibilityLabel(text)
    }
  }
}
