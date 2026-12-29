import SwiftUI

struct NoticeEvent: Equatable {
  let message: String
  let id: AnyHashable?
  let duration: Double
}

struct TransientNotice: ViewModifier {
  let event: NoticeEvent
  @Binding var visible: Bool
  @Binding var start: Date
  @Environment(\.accessibilityVoiceOverEnabled) var voiceOver
  @Environment(\.pulseReducedMotion) var reduced
  func body(content: Content) -> some View {
    content.padding(.horizontal, 18).frame(minHeight: 52)
      .foregroundStyle(PulseTheme.inverse)
      .background(PulseTheme.ink, in: Capsule()).shadow(
        color: .black.opacity(0.15), radius: 12, y: 6
      )
      .transition(reduced ? .opacity : .opacity.combined(with: .move(edge: .bottom)))
      .accessibilityAction(.escape) { visible = false }
      .accessibilityAction(named: "Dismiss") { visible = false }
      .task(id: event) {
        start = .now
        if voiceOver { AccessibilityNotification.Announcement(event.message).post() }
        do {
          try await Task.sleep(for: .seconds(max(voiceOver ? 8 : 0.1, event.duration)))
          try Task.checkCancellation()
          visible = false
        } catch {}
      }
  }
}
