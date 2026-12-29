import SwiftUI

public struct DynamicHeightSheet<Content: View>: View {
  private let content: Content
  private let floating: Bool
  @State private var measured: CGFloat = 300
  public init(@ViewBuilder content: () -> Content) {
    self.init(floating: false, content: content)
  }
  init(floating: Bool, @ViewBuilder content: () -> Content) {
    self.floating = floating
    self.content = content()
  }
  public var body: some View {
    ScrollView {
      content.frame(maxWidth: .infinity).fixedSize(horizontal: false, vertical: true)
        .onGeometryChange(for: CGFloat.self) {
          ceil($0.size.height)
        } action: { height in
          if height > 0 { measured = height }
        }
    }.scrollBounceBehavior(.basedOnSize).scrollIndicators(.hidden).scrollDismissesKeyboard(
      .interactively
    )
    .presentationDetents([.height(max(100, measured))]).presentationDragIndicator(
      floating ? .hidden : .visible
    )
    .presentationCornerRadius(floating ? 0 : PulseTheme.sheetRadius).presentationBackground(
      floating ? Color.clear : PulseTheme.panel
    )
    .pulseChange(measured)
  }
}
