import SwiftUI

public struct PulseDestination: Hashable, Sendable {
  public let title: String
  public let icon: String
  public let badge: Int
  public init(_ title: String, _ icon: String, badge: Int = 0) {
    self.title = title
    self.icon = icon
    self.badge = max(0, badge)
  }
}

struct NavigationGlyph: View {
  let item: PulseDestination
  var size: CGFloat = 20
  var body: some View {
    Image(systemName: item.icon).font(.system(size: size, weight: .semibold))
      .frame(width: size + 6, height: size + 6)
      .overlay(alignment: .topTrailing) {
        if item.badge > 0 {
          Text(item.badge > 99 ? "99+" : String(item.badge)).font(
            .system(size: 10, weight: .bold, design: .rounded)
          )
          .foregroundStyle(.white).padding(.horizontal, 4).frame(minWidth: 18, minHeight: 18)
          .background(PulseTheme.danger, in: Capsule()).overlay(
            Capsule().stroke(.white, lineWidth: 1.5)
          )
          .fixedSize().offset(x: 9, y: -9)
        }
      }
  }
}

extension View {
  func navDestination(_ item: PulseDestination, selected: Bool) -> some View {
    accessibilityLabel(Text(item.title)).accessibilityValue(
      item.badge > 0 ? Text("\(item.badge) new") : Text("")
    )
    .accessibilityAddTraits(selected ? .isSelected : [])
  }
  func navChrome<S: InsettableShape>(_ shape: S) -> some View {
    self.navSurface(shape)
      .overlay(
        shape.strokeBorder(
          LinearGradient(
            colors: [.white.opacity(0.52), PulseTheme.border], startPoint: .top, endPoint: .bottom),
          lineWidth: 1
        ).allowsHitTesting(false)
      )
      .shadow(color: .black.opacity(0.10), radius: 10, y: 5)
  }
}
