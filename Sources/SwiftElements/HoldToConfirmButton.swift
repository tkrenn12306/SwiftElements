import SwiftUI

public struct HoldToConfirmButton: View {
  @Environment(\.pulseSize) private var metrics
  private let role: ButtonRole?
  private let labels: PulseActionLabels
  private let external: PulseOperation?
  @State private var local = PulseOperation()
  private var operation: PulseOperation { external ?? local }
  private var done: Bool { operation.phase == .succeeded }
  private var destructive: Bool { role == .destructive }
  private var tone: PulseTone { done ? .success : (destructive ? .danger : .neutral) }
  @Environment(\.pulseReducedMotion) private var reduced
  private let title: String
  private let action: @MainActor () async -> PulseOperation.Outcome
  @Environment(\.isEnabled) private var enabled
  @State private var ask = false
  @State private var progress = 0.0
  public init(
    _ title: String = "Hold to confirm", role: ButtonRole? = nil,
    completedTitle: String = "Confirmed", action: @escaping () -> Void
  ) {
    self.title = title
    self.role = role
    labels = .init(working: "Working", success: completedTitle)
    external = nil
    self.action = {
      action()
      return .succeeded
    }
  }

  public init(
    _ title: String = "Hold to confirm", role: ButtonRole? = nil,
    operation: PulseOperation,
    labels: PulseActionLabels = .init(
      working: "Working", success: "Confirmed", retry: "Hold to retry"),
    perform: @escaping @MainActor () async -> PulseOperation.Outcome
  ) {
    self.title = title
    self.role = role
    self.labels = labels
    external = operation
    self.action = perform
  }

  public var body: some View {
    Label(
      labels.title(title, for: operation.phase),
      systemImage: done
        ? "checkmark"
        : !operation.phase.canStart ? "clock" : (destructive ? "trash" : "hand.tap.fill")
    )
    .contentTransition(.symbolEffect(.replace))
    .pulseSurface(tone).opacity(enabled ? 1 : 0.5)
    .scaleEffect(progress > 0 && !reduced ? 0.975 : 1)
    .shadow(color: tone.fill.opacity(progress * 0.25), radius: 10, y: 4)
    .overlay {
      GeometryReader { proxy in
        (destructive ? Color.black : PulseTheme.accent).opacity(done ? 0 : 0.28).frame(
          width: proxy.size.width * progress)
      }.clipShape(metrics.shape)
    }
    .overlay {
      metrics.shape.inset(by: 2).trim(from: 0, to: done ? 0 : progress)
        .stroke(
          destructive ? Color.white : PulseTheme.accent,
          style: StrokeStyle(lineWidth: 2, lineCap: .round)
        )
        .allowsHitTesting(false)
    }
    .pulseChange(done)
    .onLongPressGesture(minimumDuration: 1.25, maximumDistance: 24) {
      confirm()
    } onPressingChanged: { pressing in
      guard enabled, operation.phase.canStart else {
        progress = 0
        return
      }
      withAnimation(reduced ? nil : pressing ? .linear(duration: 1.25) : .easeOut(duration: 0.16)) {
        progress = pressing ? 1 : 0
      }
    }
    .accessibilityAddTraits(.isButton)
    .accessibilityAction { if operation.phase.canStart { ask = true } }
    .confirmationDialog(title, isPresented: $ask) {
      Button("Confirm", role: role, action: confirm)
    }
    .modifier(OperationFeedback(operation: operation, automaticReset: external == nil))
  }

  private func confirm() {
    guard enabled, operation.phase.canStart else { return }
    progress = 0
    operation.start(action)
  }
}
