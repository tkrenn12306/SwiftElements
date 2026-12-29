import SwiftUI

public struct PermissionSheet: View {
  private let title: String
  private let message: String
  private let icon: String
  private let cancelTitle: String?
  private let actionTitle: String
  private let onRequest: () -> Void

  public init(
    title: String, message: String, cancelTitle: String? = "Not now",
    icon: String = "bell.badge.fill",
    actionTitle: String = "Continue", onRequest: @escaping () -> Void
  ) {
    self.title = title
    self.cancelTitle = cancelTitle
    self.message = message
    self.icon = icon
    self.actionTitle = actionTitle
    self.onRequest = onRequest
  }
  public var body: some View {
    DecisionTray(
      title: title, message: message, icon: icon, actionTitle: actionTitle,
      cancelTitle: cancelTitle,
      tone: .neutral, accent: PulseTheme.accent, action: onRequest)
  }
}
