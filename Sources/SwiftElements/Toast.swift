import SwiftUI

public struct Toast: View {
  private let message: String
  private let eventID: AnyHashable?
  @State private var start = Date()
  private let icon: String
  @Binding private var visible: Bool
  private let duration: Double
  private let actionTitle: String?
  private let action: () -> Void

  public init(
    message: String, icon: String = "checkmark.circle.fill", visible: Binding<Bool>,
    duration: Double = 3, eventID: AnyHashable? = nil, actionTitle: String? = nil,
    action: @escaping () -> Void = {}
  ) {
    self.message = message
    self.eventID = eventID
    self.icon = icon
    self._visible = visible
    self.duration = duration
    self.actionTitle = actionTitle
    self.action = action
  }
  public var body: some View {
    ZStack {
      if visible {
        HStack(spacing: 10) {
          Image(systemName: icon).font(.subheadline.weight(.semibold)).foregroundStyle(
            PulseTheme.light)
          Text(message).font(.subheadline.weight(.medium))
          if let actionTitle {
            Rectangle().fill(PulseTheme.inverse.opacity(0.18)).frame(width: 1, height: 18)
            Button(actionTitle) {
              visible = false
              action()
            }.buttonStyle(TouchStyle()).font(PulseTheme.TypeScale.action).frame(
              minHeight: PulseTheme.target)
          }
        }.modifier(
          TransientNotice(
            event: NoticeEvent(message: message, id: eventID, duration: duration),
            visible: $visible, start: $start))
      }
    }.pulseChange(visible)
  }
}
