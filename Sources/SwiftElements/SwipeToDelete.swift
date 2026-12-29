import SwiftUI

public struct SwipeToDelete<Content: View>: View {
  private let fullSwipe: Bool
  private let title: String
  private let onDelete: @MainActor () -> Void
  private let content: Content

  public init(
    title: String = "Delete", fullSwipe: Bool = true, onDelete: @escaping @MainActor () -> Void,
    @ViewBuilder content: () -> Content
  ) {
    self.onDelete = onDelete
    self.fullSwipe = fullSwipe
    self.title = title
    self.content = content()
  }
  public var body: some View {
    SwipeActionRow(
      actions: [ButtonOption(title, icon: "trash", role: .destructive, action: onDelete)],
      destructiveLast: true, fullSwipe: fullSwipe
    ) { content }
  }
}
