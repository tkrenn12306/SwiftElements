import SwiftUI

public struct ElasticButton: View {
  private let title: String
  private let action: () -> Void
  @Environment(\.pulseReducedMotion) private var reduced
  @GestureState private var touch: DragGesture.Value?
  @State private var size = CGSize(width: 150, height: 54)

  private var anchor: UnitPoint {
    guard let touch else { return .center }
    return .init(
      x: max(0, min(1, touch.startLocation.x / max(1, size.width))),
      y: max(0, min(1, touch.startLocation.y / max(1, size.height))))
  }

  private var offset: CGSize {
    guard let touch, !reduced else { return .zero }
    let x = touch.translation.width
    let y = touch.translation.height
    return .init(width: 21 * tanh(x / 60), height: 12 * tanh(y / 38))
  }

  public init(_ title: String = "Bounce", action: @escaping () -> Void) {
    self.title = title
    self.action = action
  }

  public var body: some View {
    Button(action: action) {
      Label {
        PulseControlTitle(text: title)
      } icon: {
        Image(systemName: "waveform.path")
      }
      .pulseSurface()
      .background {
        GeometryReader { proxy in
          Color.clear.onAppear { size = proxy.size }
            .onChange(of: proxy.size) { size = $1 }
        }
      }
      .scaleEffect(
        x: touch == nil || reduced ? 1 : 0.94 + abs(offset.width) / 120,
        y: touch == nil || reduced ? 1 : 0.91 - abs(offset.height) / 85, anchor: anchor
      )
      .rotationEffect(.degrees(offset.width * 0.19), anchor: anchor).offset(offset)
    }
    .buttonStyle(TouchStyle(scale: 1))
    .simultaneousGesture(
      DragGesture(minimumDistance: 0).updating($touch) { value, state, _ in
        state = value
      }
    )
    .animation(
      reduced
        ? nil : (touch == nil ? PulseTheme.Motion.rebound : PulseTheme.Motion.stretch),
      value: touch?.location)
  }
}
