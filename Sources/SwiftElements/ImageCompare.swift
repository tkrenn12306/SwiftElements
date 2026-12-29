import SwiftUI

public struct ImageCompare<Before: View, After: View>: View {
  @Binding private var position: Double
  private let before: Before
  private let after: After

  public init(
    position: Binding<Double>, @ViewBuilder before: () -> Before, @ViewBuilder after: () -> After
  ) {
    self._position = position
    self.before = before()
    self.after = after()
  }
  public var body: some View {
    let fraction = max(0, min(1, position))
    GeometryReader { geo in
      let x = geo.size.width * fraction
      ZStack(alignment: .leading) {
        after.frame(width: geo.size.width, height: geo.size.height)
        before.frame(width: geo.size.width, height: geo.size.height).mask(alignment: .leading) {
          Rectangle().frame(width: max(0, x))
        }
        Rectangle().fill(.white).frame(width: 2).offset(x: x - 1)
        Image(systemName: "arrow.left.and.right").tileIcon(PulseTheme.target).navSurface(Circle())
          .offset(
            x: min(max(22, x), max(22, geo.size.width - 22)) - 22)
      }.contentShape(Rectangle()).gesture(
        DragGesture(minimumDistance: 0).onChanged {
          position = min(1, max(0, $0.location.x / max(1, geo.size.width)))
        })
    }.environment(\.layoutDirection, .leftToRight).clipShape(PulseTheme.shape).accessibilityElement(
      children: .ignore
    ).accessibilityLabel(
      "Comparison"
    ).accessibilityValue(fraction.formatted(.percent)).accessibilityAdjustableAction { d in
      position = max(0, min(1, fraction + (d == .increment ? 0.1 : -0.1)))
    }
  }
}
