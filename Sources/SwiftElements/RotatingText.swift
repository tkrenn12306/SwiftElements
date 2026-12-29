import SwiftUI

public struct RotatingText: View {
  private let prefix: String
  private let words: [String]
  private let interval: Double
  @State private var index = 0
  @Environment(\.pulseReducedMotion) private var reduced
  public init(prefix: String = "", words: [String], interval: Double = 2.2) {
    self.prefix = prefix
    self.words = words
    self.interval = max(0.5, interval)
  }
  public var body: some View {
    HStack(spacing: 7) {
      if !prefix.isEmpty { Text(prefix) }
      if !words.isEmpty {
        ZStack(alignment: .leading) {
          ForEach(words.indices, id: \.self) { i in
            Text(words[i]).hidden().accessibilityHidden(true)
          }
          Text(words[index % words.count]).id(index)
            .foregroundStyle(PulseTheme.link)
            .transition(
              .asymmetric(
                insertion: .move(edge: .bottom).combined(with: .opacity),
                removal: .move(edge: .top).combined(with: .opacity)))
        }
      }
    }.clipped().animation(reduced ? nil : PulseTheme.Motion.expand, value: index)
      .lineLimit(1).minimumScaleFactor(0.65).id(words).task(id: reduced || words.count < 2) {
        guard !reduced, words.count > 1 else { return }
        do {
          while !Task.isCancelled {
            try await Task.sleep(for: .seconds(interval))
            index = (index + 1) % words.count
          }
        } catch {}
      }
  }
}
