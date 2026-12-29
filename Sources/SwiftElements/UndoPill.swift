import SwiftUI

public struct UndoPill: View {
  private let message: String
  private let eventID: AnyHashable?
  @Binding private var visible: Bool
  private let duration: Double
  @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
  private let onUndo: () -> Void
  @State private var start = Date()
  public init(
    message: String, visible: Binding<Bool>, duration: Double = 5, eventID: AnyHashable? = nil,
    onUndo: @escaping () -> Void
  ) {
    self.message = message
    self.eventID = eventID
    self._visible = visible
    self.duration = duration
    self.onUndo = onUndo
  }
  public var body: some View {
    ZStack {
      if visible {
        HStack {
          TimelineView(.periodic(from: .now, by: 0.1)) { ctx in
            let progress = max(
              0, 1 - ctx.date.timeIntervalSince(start) / max(duration, voiceOver ? 8 : 0.1))
            Circle().trim(from: 0, to: progress).stroke(
              style: StrokeStyle(lineWidth: 2.5, lineCap: .round)
            ).foregroundStyle(PulseTheme.light).rotationEffect(.degrees(-90))
              .frame(width: 17, height: 17)
          }
          Text(message).font(.subheadline.weight(.medium)).lineLimit(2)
          Spacer()
          Button("Undo") {
            visible = false
            onUndo()
          }.font(PulseTheme.TypeScale.action).buttonStyle(TouchStyle()).frame(
            minHeight: PulseTheme.target)
        }.modifier(
          TransientNotice(
            event: NoticeEvent(message: message, id: eventID, duration: duration),
            visible: $visible, start: $start))
      }
    }.pulseChange(visible)
  }
}
