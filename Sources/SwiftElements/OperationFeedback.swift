import SwiftUI

struct OperationFeedback: ViewModifier {
  let operation: PulseOperation
  let automaticReset: Bool
  func body(content: Content) -> some View {
    VStack(spacing: 6) {
      content
      if case .failed(let reason) = operation.phase, !reason.isEmpty {
        Text(reason).font(PulseTheme.TypeScale.caption).foregroundStyle(PulseTheme.errorText)
          .multilineTextAlignment(.center).fixedSize(horizontal: false, vertical: true)
      }
    }
    .pulseChange(operation.phase)
    .sensoryFeedback(trigger: operation.phase) { _, phase in
      if phase == .succeeded { return .success }
      if case .failed = phase { return .error }
      return nil
    }
    .task(id: operation.phase) {
      guard automaticReset, operation.phase == .succeeded else { return }
      do {
        try await Task.sleep(for: .seconds(1.6))
        if operation.phase == .succeeded { operation.reset() }
      } catch {}
    }
  }
}
