import SwiftUI

public struct MarqueeText: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var width: CGFloat = 1
  @State private var pausedAt: Date?
  @State private var pausedTime: TimeInterval = 0
  @State private var start = Date()
  private let speed: Double
  public init(_ text: String, speed: Double = 45) {
    self.text = text
    self.speed = max(1, speed)
  }
  private func pause() {
    if let date = pausedAt {
      pausedTime += Date().timeIntervalSince(date)
      pausedAt = nil
    } else {
      pausedAt = Date()
    }
  }
  public var body: some View {
    if reduced {
      Text(text).fixedSize(horizontal: false, vertical: true)
    } else {
      Text(text).lineLimit(1).hidden().frame(maxWidth: .infinity)
        .overlay {
          GeometryReader { geo in
            let length = width + 32
            let copies = max(2, Int(ceil(geo.size.width / length)) + 1)
            TimelineView(.animation(minimumInterval: 1 / 60, paused: pausedAt != nil)) { frame in
              let travelled =
                max(0, (pausedAt ?? frame.date).timeIntervalSince(start) - pausedTime) * speed
              let t = travelled.truncatingRemainder(dividingBy: length) / length
              HStack(spacing: 32) {
                ForEach(0..<copies, id: \.self) { i in
                  Text(text).fixedSize().onGeometryChange(for: CGFloat.self) {
                    $0.size.width
                  } action: {
                    if i == 0 { width = $0 }
                  }
                }
              }.fixedSize().offset(x: -length * t)
            }
          }
        }.clipped()
        .mask(
          LinearGradient(
            colors: [.clear, .black, .black, .black, .black, .clear], startPoint: .leading,
            endPoint: .trailing)
        )
        .contentShape(Rectangle()).onTapGesture(perform: pause)
        .spokenText(text).accessibilityAddTraits(.isButton).accessibilityHint(
          pausedAt == nil ? "Pause" : "Resume"
        ).accessibilityAction { pause() }
    }
  }
}
