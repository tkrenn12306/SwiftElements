import SwiftUI

public struct InlineAlert: View {
  private let status: PulseStatus
  private let title: String
  private let message: String
  private let actionTitle: String?
  private let action: () -> Void

  public init(
    status: PulseStatus, title: String, message: String, actionTitle: String? = nil,
    action: @escaping () -> Void = {}
  ) {
    self.status = status
    self.title = title
    self.message = message
    self.actionTitle = actionTitle
    self.action = action
  }
  public var body: some View {

    HStack(alignment: .top, spacing: 12) {
      StatusMark(status: status, size: 24).padding(4)
      VStack(alignment: .leading, spacing: 5) {
        Text(title).font(PulseTheme.TypeScale.title)
        Text(message).font(.subheadline).foregroundStyle(PulseTheme.muted).fixedSize(
          horizontal: false, vertical: true)
        if let actionTitle {
          Button(action: action) {
            Label(actionTitle, systemImage: "arrow.clockwise").elementAction(
              secondary: status == .success)
          }
          .buttonStyle(TouchStyle()).padding(.top, 8)
        }
      }.frame(maxWidth: .infinity, alignment: .leading)
    }.elementPanel(18).pulseChange(status).sensoryFeedback(.selection, trigger: status)
  }
}
