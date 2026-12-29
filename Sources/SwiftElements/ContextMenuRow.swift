import SwiftUI

public struct ContextMenuRow<Content: View, PreviewContent: View>: View {
  private let actions: [ButtonOption]
  private let content: Content
  private let preview: PreviewContent

  public init(
    actions: [ButtonOption], @ViewBuilder content: () -> Content,
    @ViewBuilder preview: () -> PreviewContent
  ) {
    self.actions = actions
    self.content = content()
    self.preview = preview()
  }
  public var body: some View {
    HStack(spacing: 4) {
      content
      if !actions.isEmpty {
        Menu {
          ForEach(actions) { item in
            Button(item.title, systemImage: item.icon, role: item.role) { item.action() }
          }
        } label: {
          Image(systemName: "ellipsis").tileIcon(44).background(PulseTheme.raised, in: Circle())
        }.accessibilityLabel("More options")
      }
    }.contentShape(.contextMenuPreview, PulseTheme.shape).contextMenu {
      ForEach(actions) { item in
        Button(item.title, systemImage: item.icon, role: item.role) { item.action() }
      }
    } preview: {
      preview
    }.accessibilityActions {
      ForEach(actions) { item in Button(item.title, role: item.role, action: item.action) }
    }
  }
}
