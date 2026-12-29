import SwiftUI

public struct ConfirmSheet: View {
  private let title: String
  private let message: String
  private let icon: String
  private let cancelTitle: String?
  private let actionTitle: String
  private let onConfirm: () -> Void

  public init(
    title: String, message: String, cancelTitle: String? = "Cancel",
    icon: String = "paperplane.fill",
    actionTitle: String = "Publish", onConfirm: @escaping () -> Void
  ) {
    self.title = title
    self.cancelTitle = cancelTitle
    self.message = message
    self.icon = icon
    self.actionTitle = actionTitle
    self.onConfirm = onConfirm
  }
  public var body: some View {
    DecisionTray(
      title: title, message: message, icon: icon, actionTitle: actionTitle,
      cancelTitle: cancelTitle,
      tone: .neutral, accent: PulseTheme.accent, action: onConfirm)
  }
}
