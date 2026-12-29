import SwiftUI

extension View {
  func mediaPanel(inset: CGFloat = 16) -> some View {
    let shape = RoundedRectangle(cornerRadius: 24, style: .continuous)
    return self.padding(inset).foregroundStyle(PulseTheme.ink)
      .background(PulseTheme.panel, in: shape).overlay(shape.strokeBorder(PulseTheme.border))
      .shadow(color: .black.opacity(0.035), radius: 8, y: 4)
  }
  func mediaAction() -> some View {
    self.font(PulseTheme.TypeScale.action).padding(.horizontal, 18).frame(minHeight: 44)
      .foregroundStyle(PulseTheme.inverse).background(PulseTheme.ink, in: Capsule())
  }
}

func mediaClock(_ seconds: Double) -> String {
  let n = Int(min(8_640_000, max(0, seconds.isFinite ? seconds : 0)))
  return String(format: "%d:%02d", n / 60, n % 60)
}
