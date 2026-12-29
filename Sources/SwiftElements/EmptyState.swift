import SwiftUI

public struct EmptyState: View {
  private let icon: String
  private let title: String
  private let message: String
  private let actionTitle: String
  private let action: () -> Void

  public init(
    icon: String, title: String, message: String, actionTitle: String, action: @escaping () -> Void
  ) {
    self.icon = icon
    self.title = title
    self.message = message
    self.actionTitle = actionTitle
    self.action = action
  }
  public var body: some View {
    Card {
      VStack(spacing: PulseTheme.Space.md) {
        Image(systemName: icon).font(.title).frame(width: 66, height: 66).background(
          PulseTheme.raised, in: Circle())
        Text(title).font(.title3.bold())
        Text(message).font(PulseTheme.TypeScale.detail).foregroundStyle(PulseTheme.muted)
          .multilineTextAlignment(
            .center)
        Button(action: action) { Text(actionTitle).cardControl() }.buttonStyle(TouchStyle())
          .padding(.top, 6)
      }.frame(maxWidth: .infinity)
    }
  }
}
