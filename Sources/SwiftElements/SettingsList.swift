import SwiftUI

public struct SettingsList<Content: View>: View {
  private let title: String
  private let footer: String
  private let content: Content

  public init(title: String, footer: String = "", @ViewBuilder content: () -> Content) {
    self.title = title
    self.footer = footer
    self.content = content()
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 9) {
      Text(title.uppercased()).font(PulseTheme.TypeScale.eyebrow).tracking(1).foregroundStyle(
        PulseTheme.muted)
      VStack(alignment: .leading, spacing: PulseTheme.Space.md) { content }.tint(PulseTheme.accent)
        .padding().frame(
          maxWidth: .infinity, alignment: .leading
        ).background(PulseTheme.panel, in: PulseTheme.shape).overlay(
          PulseTheme.shape.strokeBorder(PulseTheme.border))
      if !footer.isEmpty { Text(footer).font(.footnote).foregroundStyle(.secondary) }
    }
  }
}
