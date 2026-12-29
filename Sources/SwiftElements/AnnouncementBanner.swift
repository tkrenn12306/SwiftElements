import SwiftUI

public struct AnnouncementBanner: View {
  private let title: String
  private let icon: String
  @Binding private var visible: Bool

  private let detail: String?
  public init(
    title: String, icon: String = "bell.badge", visible: Binding<Bool>, detail: String? = nil
  ) {
    self.detail = detail
    self.title = title
    self.icon = icon
    self._visible = visible
  }
  public var body: some View {

    if visible {
      HStack(spacing: 12) {
        Image(systemName: icon).elementGlyph(PulseTheme.link, size: 40)
        VStack(alignment: .leading, spacing: 3) {
          Text(title).font(PulseTheme.TypeScale.action)
          if let detail { Text(detail).font(.caption).foregroundStyle(PulseTheme.muted) }
        }
        Spacer(minLength: 0)
        Button {
          visible = false
        } label: {
          Image(systemName: "xmark").font(.footnote.weight(.semibold)).tileIcon(44)
        }.accessibilityLabel("Dismiss")
      }.buttonStyle(TouchStyle()).padding(.leading, 14).padding(.trailing, 4).padding(.vertical, 12)
        .foregroundStyle(PulseTheme.ink).background(
          LinearGradient(
            colors: [
              PulseTheme.accent.opacity(0.20), PulseTheme.light.opacity(0.08),
              PulseTheme.accent.opacity(0.14),
            ], startPoint: .topLeading, endPoint: .bottomTrailing), in: PulseTheme.shape
        )
        .overlay(PulseTheme.shape.strokeBorder(PulseTheme.accent.opacity(0.18)))
        .transition(.move(edge: .top).combined(with: .opacity))
    }
  }
}
