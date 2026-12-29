import LocalAuthentication
import SwiftUI

public struct FaceIDButton: View {
  @Environment(\.pulseReducedMotion) private var reduced
  private let reason: String
  private let completion: (Result<Void, Error>) -> Void

  private let labels: PulseActionLabels
  public init(
    reason: String, labels: PulseActionLabels = .init(working: "Scanning", success: "Unlocked"),
    completion: @escaping (Result<Void, Error>) -> Void
  ) {
    self.labels = labels
    self.reason = reason
    self.completion = completion
  }

  private func authenticate() async throws {
    let context = LAContext()
    context.localizedFallbackTitle = ""
    do {
      var error: NSError?
      guard context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error),
        context.biometryType == .faceID
      else {
        throw error ?? LAError(.biometryNotAvailable) as NSError
      }
      try await withTaskCancellationHandler {
        guard
          try await context.evaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics, localizedReason: reason)
        else { throw LAError(.authenticationFailed) }
      } onCancel: {
        context.invalidate()
      }
      try Task.checkCancellation()
      completion(.success(()))
    } catch {
      if !Task.isCancelled { completion(.failure(error)) }
      if let auth = error as? LAError, [.userCancel, .systemCancel, .appCancel].contains(auth.code)
      {
        throw CancellationError()
      }
      throw error
    }
  }

  public var body: some View {
    OperationControl(run: { _ in try await authenticate() }) { stage, progress in
      let busy = stage == .busy
      let text = stage.label("Unlock", labels.working, labels.success, retry: labels.retry)
      HStack(spacing: PulseTheme.gap) {
        if busy {
          Image(systemName: "faceid").font(.title3).overlay {
            Cycle(seconds: 1.2) { t in
              Capsule().fill(PulseTheme.accent).frame(width: 24, height: 2).shadow(
                color: PulseTheme.accent, radius: 3
              )
              .offset(y: reduced ? 0 : cos(t * 2 * .pi) * 9)
            }
          }
        } else {
          Image(
            systemName: stage == .done
              ? "lock.open.fill" : stage == .failed ? "arrow.clockwise" : "faceid"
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
