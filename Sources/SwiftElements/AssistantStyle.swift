import SwiftUI

/// The same inset, outline and type scale for a single answer and a complete thread.
extension View {
  func assistantPanel(inset: CGFloat = 16) -> some View {
    self.font(.subheadline).foregroundStyle(PulseTheme.ink)
      .padding(inset).frame(maxWidth: 408, alignment: .leading)
      .background(PulseTheme.panel, in: .rect(cornerRadius: 22))
      .overlay(RoundedRectangle(cornerRadius: 22).strokeBorder(PulseTheme.border))
  }

  func assistantAction(primary: Bool = false) -> some View {
    self.font(.system(.footnote, weight: .medium)).lineLimit(1).minimumScaleFactor(0.78)
      .foregroundStyle(primary ? PulseTheme.inverse : PulseTheme.ink)
      .padding(.horizontal, 14).frame(minHeight: 40)
      .background(primary ? PulseTheme.ink : PulseTheme.panel, in: Capsule())
      .overlay(Capsule().strokeBorder(primary ? .clear : PulseTheme.border))
      .frame(minHeight: 44).contentShape(Rectangle())
  }
}

struct AssistantMark: View {
  var size: CGFloat = 24
  var body: some View {
    Image(systemName: "sparkles").font(.system(size: size * 0.6, weight: .medium))
      .foregroundStyle(.white).frame(width: size, height: size)
      .background(
        LinearGradient(
          colors: [PulseTheme.light, PulseTheme.accent, Color(red: 0.36, green: 0.29, blue: 0.95)],
          startPoint: .topLeading, endPoint: .bottomTrailing), in: .rect(cornerRadius: size * 0.34)
      )
      .accessibilityHidden(true)
  }
}
