import SwiftUI

public struct GradientButton: View {
  @Environment(\.pulseSize) private var metrics
  private let title: String
  private let action: () -> Void

  public init(_ title: String = "Explore", action: @escaping () -> Void) {
    self.title = title
    self.action = action
  }

  public var body: some View {
    Button(action: action) {
      Cycle(seconds: 5) { phase in
        let t = sin(phase * 2 * .pi)
        Label(title, systemImage: "safari.fill")
          .pulseFrame().labelStyle(PulseLabel(symbol: .white)).foregroundStyle(.white)
          .background(
            LinearGradient(
              colors: [PulseTheme.midnight, PulseTheme.deep, PulseTheme.accent, PulseTheme.deep],
              startPoint: .init(x: -0.35 + t * 0.32, y: 0.1),
              endPoint: .init(x: 1.2 + t * 0.32, y: 0.84)), in: metrics.shape
          )
          .overlay(metrics.shape.strokeBorder(.white.opacity(0.2)))
          .frame(minHeight: PulseTheme.target)
          .overlay {
            LinearGradient(
              colors: [.clear, .white.opacity(0.12), .clear],
              startPoint: .init(x: -0.5 + t * 0.7, y: 0),
              endPoint: .init(x: 1.5 + t * 0.7, y: 1)
            ).clipShape(metrics.shape).allowsHitTesting(false)
          }
      }.shadow(color: PulseTheme.accent.opacity(0.26), radius: 12, y: 6)
    }.buttonStyle(TouchStyle())
  }
}
