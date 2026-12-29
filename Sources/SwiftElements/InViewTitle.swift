import SwiftUI

public struct InViewTitle: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var visible = false
  public init(_ text: String) {
    self.text = text
  }
  public var body: some View {
    Text(text).opacity(visible || reduced ? 1 : 0)
      .blur(radius: visible || reduced ? 0 : 6).offset(y: visible || reduced ? 0 : 24).clipped()
      .animation(reduced ? nil : .spring(duration: 0.72, bounce: 0.16), value: visible)
      .onGeometryChange(for: Bool.self) { proxy in
        if let bounds = proxy.bounds(of: .scrollView) {
          let rect = CGRect(origin: .zero, size: proxy.size)
          return bounds.intersection(rect).height > rect.height * 0.35
        }
        return true
      } action: {
        visible = $0
      }
  }
}
