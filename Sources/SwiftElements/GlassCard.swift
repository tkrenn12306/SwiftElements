import SwiftUI

public struct GlassCard<Content: View>: View {
  private let content: Content

  public init(@ViewBuilder content: () -> Content) {
    self.content = content()

  }
  public var body: some View {
    content.padding(PulseTheme.cardPadding).navSurface(PulseTheme.cardShape)
  }
}
