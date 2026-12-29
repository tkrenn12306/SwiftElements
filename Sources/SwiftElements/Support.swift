import SwiftUI

public struct ButtonOption: Identifiable {
  public let id = UUID()
  public let title: String
  public let icon: String
  public let role: ButtonRole?
  public let action: @MainActor () -> Void

  public init(
    _ title: String, icon: String, role: ButtonRole? = nil, action: @escaping @MainActor () -> Void
  ) {
    self.title = title
    self.icon = icon
    self.role = role
    self.action = action
  }
}

/// Keep short labels on one line even when symbol widths round to fractional points.
struct PulseControlTitle: View {
  let text: String
  @Environment(\.dynamicTypeSize) private var dynamicTypeSize
  var body: some View {
    Text(text)
      .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 1)
      .minimumScaleFactor(dynamicTypeSize.isAccessibilitySize ? 1 : 0.8)
      .layoutPriority(1)
  }
}

struct TouchStyle: ButtonStyle {
  @Environment(\.isEnabled) var enabled
  @Environment(\.pulseReducedMotion) var reduced
  var scale: CGFloat = 0.973

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .opacity(enabled ? (configuration.isPressed ? 0.82 : 1) : 0.52)
      .scaleEffect(configuration.isPressed && !reduced ? scale : 1)
      .animation(
        reduced
          ? nil : (configuration.isPressed ? PulseTheme.Motion.press : PulseTheme.Motion.release),
        value: configuration.isPressed
      )
  }
}

extension View {
  func crystal(radius: CGFloat = 40) -> some View {
    modifier(CrystalSurface(radius: radius))
  }
}

private struct CrystalSurface: ViewModifier {
  let radius: CGFloat
  @Environment(\.accessibilityReduceTransparency) var opaque
  @Environment(\.colorSchemeContrast) var contrast
  func body(content: Content) -> some View {
    let edge = RoundedRectangle(cornerRadius: radius, style: .continuous)
    content.background {
      if opaque || contrast == .increased {
        edge.fill(PulseTheme.midnight)
      } else if #available(iOS 26, *) {
        Color.clear.glassEffect(
          .regular.tint(PulseTheme.midnight.opacity(0.55)).interactive(), in: edge)
      } else {
        edge.fill(.ultraThinMaterial).overlay(edge.fill(PulseTheme.midnight.opacity(0.56)))
      }
    }
    .overlay(
      edge.strokeBorder(
        LinearGradient(
          colors: [.white.opacity(0.86), .white.opacity(0.13), .white.opacity(0.48)],
          startPoint: .topLeading, endPoint: .bottomTrailing)
      ).allowsHitTesting(false)
    )
    .shadow(color: PulseTheme.midnight.opacity(0.26), radius: 12, y: 6)
  }
}
extension View {
  func tileIcon(_ size: CGFloat = 50) -> some View {
    font(.system(size: 20, weight: .semibold))
      .frame(width: size, height: size).contentShape(Circle())
  }
}

// A paused timeline keeps decorative effects still with Reduce Motion.
struct Cycle<Content: View>: View {
  @Environment(\.pulseReducedMotion) private var reduced
  let seconds: Double
  @ViewBuilder let content: (Double) -> Content

  var body: some View {
    TimelineView(.animation(minimumInterval: 1 / 30, paused: reduced)) { frame in
      let time = frame.date.timeIntervalSinceReferenceDate
      content(reduced ? 0.25 : time.truncatingRemainder(dividingBy: seconds) / seconds)
    }
  }
}

struct Orbit: View {
  @Environment(\.pulseSize) private var size
  var busy = false
  var body: some View {
    Cycle(seconds: busy ? 1.15 : 3.8) { phase in
      let light = AngularGradient(
        colors: [
          .clear, PulseTheme.deep.opacity(0.22), PulseTheme.accent, PulseTheme.light, .white,
          .clear, .clear, PulseTheme.accent, .clear,
        ], center: .center, angle: .degrees(phase * 360))
      size.shape.strokeBorder(light, lineWidth: busy ? 2.4 : 1.6)
        .background(size.shape.stroke(light, lineWidth: busy ? 6 : 4).blur(radius: busy ? 8 : 6))
    }.allowsHitTesting(false)
  }
}

public typealias ButtonWork = @MainActor () async throws -> Void
public typealias TransferWork =
  @MainActor (@escaping @MainActor (Double) -> Void) async throws -> Void

enum Stage {
  case idle, busy, done, failed

  var tone: PulseTone {
    switch self {
    case .idle, .busy: .neutral
    case .done: .success
    case .failed: .neutral
    }
  }

  func label(_ title: String, _ working: String, _ success: String, retry: String = "Retry")
    -> String
  {
    switch self {
    case .idle: title
    case .busy: working
    case .done: success
    case .failed: retry
    }
  }
}

struct OperationControl<Content: View>: View {
  let run: TransferWork
  @ViewBuilder let content: (Stage, Double) -> Content
  @State private var stage = Stage.idle
  @State private var progress = 0.0
  @State private var job: Task<Void, Never>?
  @State private var generation = 0

  var body: some View {
    Button(action: start) { content(stage, progress) }
      .buttonStyle(TouchStyle())
      .accessibilityHint(stage == .failed ? "The action failed. Try again." : "")
      .allowsHitTesting(stage != .busy && stage != .done)
      .pulseChange(stage)
      .sensoryFeedback(trigger: stage) { _, next in
        next == .done ? .success : next == .failed ? .error : nil
      }
      .onDisappear {
        generation += 1
        job?.cancel()
        stage = .idle
      }
  }

  private func start() {
    guard stage == .idle || stage == .failed else { return }
    generation += 1
    let current = generation
    progress = 0
    stage = .busy
    job = Task {
      do {
        try Task.checkCancellation()
        guard current == generation else { return }
        try await run { value in
          guard current == generation, stage == .busy, value.isFinite else { return }
          progress = min(1, max(progress, value))
        }
        try Task.checkCancellation()
        guard generation == current else { return }
        stage = .done
        try await Task.sleep(for: .seconds(1.6))
        guard generation == current else { return }
        stage = .idle
      } catch {
        guard current == generation, !Task.isCancelled else { return }
        stage = error is CancellationError ? .idle : .failed
      }
    }
  }
}
