import SwiftUI

public struct ErrorSheet: View {
  private let title: String
  private let message: String
  private let icon: String
  private let cancelTitle: String?
  private let actionTitle: String
  private let onRetry: () -> Void

  public init(
    title: String, message: String, cancelTitle: String? = "Cancel",
    icon: String = "exclamationmark.triangle.fill",
    actionTitle: String = "Try again", onRetry: @escaping () -> Void
  ) {
    self.title = title
    self.cancelTitle = cancelTitle
    self.message = message
    self.icon = icon
    self.actionTitle = actionTitle
    self.onRetry = onRetry
  }
  public var body: some View {
    DecisionTray(
      title: title, message: message, icon: icon, actionTitle: actionTitle,
      cancelTitle: cancelTitle,
      tone: .danger, actionTone: .neutral, action: onRetry)
  }
}
