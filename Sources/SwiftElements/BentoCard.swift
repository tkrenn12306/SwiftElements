import SwiftUI

public struct BentoCard<Content: View>: View {
  private let content: Content
  private let height: CGFloat
  private let color: Color
  public init(
    height: CGFloat = 86, color: Color = PulseTheme.panel, @ViewBuilder content: () -> Content
  ) {
    self.content = content()
    self.height = height
    self.color = color
  }
  public var body: some View {
    content.frame(maxWidth: .infinity, minHeight: height, alignment: .topLeading)
      .padding(PulseTheme.Space.lg).cardShell(color)
  }
}
