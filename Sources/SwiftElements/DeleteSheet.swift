import SwiftUI

public struct DeleteSheet: View {
  private let title: String
  private let message: String
  private let icon: String
  private let cancelTitle: String?
  private let actionTitle: String
  private let onDelete: () -> Void

  public init(
    title: String, message: String, cancelTitle: String? = "Cancel", icon: String = "trash.fill",
    actionTitle: String = "Delete",
    onDelete: @escaping () -> Void
  ) {
    self.title = title
    self.cancelTitle = cancelTitle
    self.message = message
    self.icon = icon
    self.actionTitle = actionTitle
    self.onDelete = onDelete
  }
  public var body: some View {
    DecisionTray(
      title: title, message: message, icon: icon, actionTitle: actionTitle,
      cancelTitle: cancelTitle,
      tone: .danger, action: onDelete)
  }
}
