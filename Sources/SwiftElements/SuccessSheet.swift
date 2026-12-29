import SwiftUI

public struct SuccessSheet: View {
  private let title: String
  private let message: String
  private let icon: String
  private let cancelTitle: String?
  private let actionTitle: String
  private let onDone: () -> Void

  public init(
    title: String, message: String, cancelTitle: String? = nil, icon: String = "checkmark",
    actionTitle: String = "Done",
    onDone: @escaping () -> Void
  ) {
    self.title = title
    self.cancelTitle = cancelTitle
    self.message = message
    self.icon = icon
    self.actionTitle = actionTitle
    self.onDone = onDone
  }
  public var body: some View {
    DecisionTray(
      title: title, message: message, icon: icon, actionTitle: actionTitle,
      cancelTitle: cancelTitle,
      tone: .success, action: onDone)
  }
}
