import SwiftUI

public struct ShimmerButton: View {
  @Environment(\.pulseSize) private var metrics
  private let title: String
  private let action: () -> Void

  public init(_ title: String = "Unlock Pro", action: @escaping () -> Void) {
    self.title = title
    self.action = action
  }

  public var body: some View {
    Button(action: action) {
      Label(title, systemImage: "crown.fill")
        .pulseSurface()
        .overlay {
          Cycle(seconds: 3.6) { t in
            GeometryReader { geo in
              LinearGradient(
                colors: [
                  .clear, PulseTheme.inverse.opacity(0.12), PulseTheme.inverse.opacity(0.38),
                  PulseTheme.inverse.opacity(0.08), .clear,
                ], startPoint: .leading,
                endPoint: .trailing
              )
              .frame(width: 56).rotationEffect(.degrees(24)).scaleEffect(y: 2)
              .offset(x: (geo.size.width + 140) * min(1, t * 2.2) - 70)
            }
          }.clipShape(metrics.shape).allowsHitTesting(false)
        }
    }.buttonStyle(TouchStyle())
  }
}
