import SwiftUI

public struct ThinkingState: View {
  public enum Presentation: String, CaseIterable, Sendable {
    case lines = "Lines"
    case dots = "Dots"
    case text = "Text"
  }
  private let title: String
  private let presentation: Presentation
  private let onCancel: () -> Void
  @State private var start = Date()
  @Environment(\.pulseReducedMotion) private var reduced
  public init(
    title: String = "Thinking", presentation: Presentation = .lines, onCancel: @escaping () -> Void
  ) {
    self.title = title
    self.presentation = presentation
    self.onCancel = onCancel
  }

  private func sheen(_ t: Double) -> some View {
    let x = t.truncatingRemainder(dividingBy: 2.1) / 1.4 - 0.25
    return LinearGradient(
      colors: [.clear, PulseTheme.accent.opacity(0.38), .clear],
      startPoint: .init(x: x - 0.25, y: 0.35), endPoint: .init(x: x + 0.25, y: 0.65))
  }

  @ViewBuilder private func placeholders(_ t: Double) -> some View {
    switch presentation {
    case .lines:
      VStack(alignment: .leading, spacing: 9) {
        ForEach([0.94, 0.8, 0.54], id: \.self) { fraction in
          GeometryReader { proxy in
            Capsule().fill(PulseTheme.ink.opacity(0.075)).overlay { if !reduced { sheen(t) } }
              .clipShape(Capsule()).frame(width: proxy.size.width * fraction)
          }.frame(height: 9)
        }
      }
    case .dots:
      HStack(spacing: 6) {
        ForEach(0..<3, id: \.self) { i in
          let wave = reduced ? 0 : max(0, sin(t * 5 - Double(i) * 0.84))
          Circle().fill(PulseTheme.accent).frame(width: 8, height: 8)
            .offset(y: -7 * wave).opacity(0.55 + 0.45 * wave)
        }
      }.frame(minHeight: 45)
    case .text:
      Text(title).font(.body.weight(.medium)).foregroundStyle(PulseTheme.muted)
        .overlay { if !reduced { sheen(t).mask(Text(title).font(.body.weight(.medium))) } }
        .frame(minHeight: 45)
    }
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      HStack(spacing: 8) {
        AssistantMark()
        Text(presentation == .text ? "Thinking" : title).font(.footnote.weight(.medium))
        TimelineView(.periodic(from: start, by: 1)) { tick in
          Text("\(max(0,Int(tick.date.timeIntervalSince(start))))s").monospacedDigit().font(
            .caption
          )
          .foregroundStyle(.secondary).contentTransition(.numericText())
        }
        Spacer(minLength: 0)
        Button(action: onCancel) {
          Image(systemName: "stop.fill").font(.caption)
            .frame(width: 30, height: 30).background(PulseTheme.ink.opacity(0.055), in: Circle())
            .frame(width: 44, height: 44)
        }.buttonStyle(TouchStyle()).accessibilityLabel("Stop")
      }
      TimelineView(.animation(minimumInterval: 1 / 30, paused: reduced)) { tick in
        placeholders(tick.date.timeIntervalSince(start))
      }.accessibilityHidden(true)
    }.padding(.bottom, 5).pulseChange(presentation).onAppear { start = Date() }
  }
}
