import SwiftUI

public struct PageDots: View {
  private let count: Int
  @Binding private var selection: Int
  private let interval: TimeInterval?
  @Environment(\.scenePhase) private var scene
  @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
  @Environment(\.pulseReducedMotion) private var reduced
  @Environment(\.layoutDirection) private var direction
  @Environment(\.isEnabled) private var enabled
  @GestureState private var touching = false
  @State private var fraction: CGFloat = 0
  @State private var first: Int?
  public init(count: Int, selection: Binding<Int>, autoplay: TimeInterval? = nil) {
    self.count = count
    _selection = selection
    interval = autoplay.flatMap { $0.isFinite && $0 >= 1 && $0 <= 86400 ? $0 : nil }
  }
  private var current: Int { min(max(0, count - 1), max(0, selection)) }
  private var automatic: Bool {
    interval != nil && !reduced && !voiceOver && enabled && scene == .active && !touching
  }
  public var body: some View {
    if count > 1 {
      let n = min(count, 7)
      let start = first ?? min(max(0, current - n / 2), max(0, count - n))
      HStack(spacing: 0) {
        ForEach(start..<min(start + n, count), id: \.self) { i in
          let active = i == current
          let edge = (i == start && start > 0) || (i == start + n - 1 && start + n < count)
          Button {
            selection = i
          } label: {
            Capsule().fill(
              active
                ? PulseTheme.accent.opacity(automatic ? 0.26 : 1) : PulseTheme.muted.opacity(0.34)
            )
            .frame(width: active ? 28 : edge ? 5 : 8, height: edge && !active ? 5 : 8)
            .overlay(alignment: .leading) {
              if active && automatic {
                Capsule().fill(PulseTheme.accent).frame(width: 28 * fraction)
              }
            }.frame(width: active ? 38 : 20, height: 44).contentShape(Rectangle())
          }.buttonStyle(.plain)
        }
      }.contentShape(Rectangle()).highPriorityGesture(
        DragGesture(minimumDistance: 5).updating($touching) { _, state, _ in state = true }
          .onChanged { v in
            guard enabled, abs(v.translation.width) > abs(v.translation.height) else { return }
            if first == nil { first = start }
            let x = direction == .rightToLeft ? CGFloat(n * 20 + 18) - v.location.x : v.location.x
            selection = max(
              0,
              min(count - 1, start + min(n - 1, max(0, Int(x / CGFloat(n * 20 + 18) * CGFloat(n)))))
            )
          }
      ).onChange(of: touching) { if !touching { first = nil } }
        .pulseChange(current).sensoryFeedback(.selection, trigger: current)
        .accessibilityElement(children: .ignore).accessibilityLabel("Page").accessibilityValue(
          "\(current+1) of \(count)"
        )
        .accessibilityAdjustableAction { d in
          switch d {
          case .increment: selection = min(count - 1, current + 1)
          case .decrement: selection = max(0, current - 1)
          @unknown default: break
          }
        }
        .task(id: "\(current)-\(automatic)-\(interval ?? 0)-\(count)") {
          fraction = 0
          guard automatic, let interval else { return }
          do {
            try await Task.sleep(for: .milliseconds(20))
            withAnimation(.linear(duration: interval)) { fraction = 1 }
            try await Task.sleep(for: .seconds(interval))
            selection = (current + 1) % count
          } catch {}
        }
    }
  }
}
