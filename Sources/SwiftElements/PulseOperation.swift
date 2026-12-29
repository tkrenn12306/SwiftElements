import Foundation
import Observation

/// Keep this object in the host when an action must outlive a view.
/// Persist the business transaction ID separately if it must survive an app restart.
@Observable @MainActor public final class PulseOperation {
  public enum Phase: Sendable, Equatable {
    case idle, running, pending, succeeded
    case failed(String)
    case cancelled
    public var canStart: Bool {
      switch self {
      case .idle, .failed, .cancelled: true
      case .running, .pending, .succeeded: false
      }
    }
  }
  public enum Outcome: Equatable, Sendable {
    case succeeded, pending
    case failed(String)
    case cancelled
  }
  public private(set) var phase: Phase
  @ObservationIgnored private var job: Task<Void, Never>?
  public init(initial: Phase = .idle) {
    phase = initial == .running ? .pending : initial
  }

  /// Return .pending for an ambiguous result. Only resolve after reconciliation.
  @discardableResult public func start(_ perform: @escaping @MainActor () async -> Outcome) -> Bool
  {
    guard phase.canStart else { return false }
    phase = .running
    job = Task {
      let outcome = await perform()
      job = nil
      apply(outcome)
    }
    return true
  }

  /// Cooperative cancellation. The action decides whether cancellation was confirmed.
  public func requestCancellation() { job?.cancel() }

  public func resolve(_ result: Outcome) {
    guard phase == .pending else { return }
    apply(result)
  }

  private func apply(_ outcome: Outcome) {
    switch outcome {
    case .succeeded: phase = .succeeded
    case .failed(let reason): phase = .failed(reason)
    case .cancelled: phase = .cancelled
    case .pending: phase = .pending
    }
  }

  public func reset() {
    guard phase != .running, phase != .pending else { return }
    phase = .idle
  }
}

public struct PulseActionLabels: Sendable {
  public let working: String
  public let success: String
  public let retry: String
  public let pending: String
  public init(
    working: String, success: String, retry: String = "Retry", pending: String = "Checking status"
  ) {
    self.working = working
    self.success = success
    self.retry = retry
    self.pending = pending
  }
  public func title(_ initial: String, for phase: PulseOperation.Phase) -> String {
    switch phase {
    case .idle, .cancelled: initial
    case .running: working
    case .pending: pending
    case .succeeded: success
    case .failed: retry
    }
  }
}
