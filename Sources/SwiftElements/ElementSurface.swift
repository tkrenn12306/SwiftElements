import SwiftUI

/// Shared compact surfaces and touch targets for mobile collections and dialogs.
extension View {
  public func elementPanel(_ inset: CGFloat = 16, radius: CGFloat = 22) -> some View {
    let shape = RoundedRectangle(cornerRadius: radius, style: .continuous)
    return padding(inset).frame(maxWidth: .infinity).foregroundStyle(PulseTheme.ink)
      .background(PulseTheme.panel, in: shape).overlay(shape.strokeBorder(PulseTheme.border))
      .shadow(color: .black.opacity(0.035), radius: 9, y: 4)
  }
  public func elementAction(secondary: Bool = false) -> some View {
    font(PulseTheme.TypeScale.action).padding(.horizontal, 16).frame(minHeight: 44)
      .foregroundStyle(secondary ? PulseTheme.ink : PulseTheme.inverse)
      .background(secondary ? PulseTheme.raised : PulseTheme.ink, in: Capsule())
  }
  public func elementGlyph(_ tint: Color = PulseTheme.accent, size: CGFloat = 38) -> some View {
    font(.system(size: size * 0.45, weight: .semibold)).foregroundStyle(tint)
      .frame(width: size, height: size).background(
        tint.opacity(0.1), in: RoundedRectangle(cornerRadius: size * 0.33))
  }
  public func elementInput() -> some View {
    font(.subheadline).padding(.horizontal, 14).frame(minHeight: 46)
      .background(PulseTheme.canvas, in: RoundedRectangle(cornerRadius: 14))
      .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(PulseTheme.border))
  }
}

public struct ElementHeading: View {
  let title: String
  let subtitle: String
  public init(_ title: String, _ subtitle: String = "") {
    self.title = title
    self.subtitle = subtitle
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text(title).font(PulseTheme.TypeScale.title).tracking(-0.3)
      if !subtitle.isEmpty { Text(subtitle).font(.caption).foregroundStyle(PulseTheme.muted) }
    }.frame(maxWidth: .infinity, alignment: .leading).accessibilityAddTraits(.isHeader)
  }
}

public struct ElementRow<Artwork: View>: View {
  private let title: String
  private let detail: String
  private let artwork: Artwork
  public init(_ title: String, detail: String = "", @ViewBuilder artwork: () -> Artwork) {
    self.title = title
    self.detail = detail
    self.artwork = artwork()
  }
  public var body: some View {
    HStack(spacing: 12) {
      artwork.frame(width: 44, height: 44).clipShape(RoundedRectangle(cornerRadius: 13))
      VStack(alignment: .leading, spacing: 4) {
        Text(title).font(PulseTheme.TypeScale.action).lineLimit(2)
        if !detail.isEmpty {
          Text(detail).font(.caption).foregroundStyle(PulseTheme.muted).lineLimit(1)
        }
      }
      Spacer(minLength: 0)
    }.padding(.vertical, 4).frame(maxWidth: .infinity, alignment: .leading).contentShape(
      Rectangle()
    ).accessibilityElement(children: .combine)
  }
}
