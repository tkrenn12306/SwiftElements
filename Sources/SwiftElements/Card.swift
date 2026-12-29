import SwiftUI

public struct Card<Content: View>: View {
  private let padding: CGFloat
  private let content: Content

  public init(padding: CGFloat = PulseTheme.cardPadding, @ViewBuilder content: () -> Content) {
    self.padding = max(0, padding)
    self.content = content()

  }
  public var body: some View {
    content.frame(maxWidth: .infinity, alignment: .leading).padding(padding)
      .cardShell()
  }
}
