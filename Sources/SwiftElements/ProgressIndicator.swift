import SwiftUI

public struct ProgressIndicator: View {
  public enum Style: String, CaseIterable, Sendable {
    case dots = "Dots"
    case bars = "Bars"
    case ring = "Ring"
    case square = "Square"
    case linear = "Linear"
  }
  private let value: Double?
  private let style: Style
  private let title: String
  @Environment(\.pulseReducedMotion) private var reduced
  public init(value: Double?, ring: Bool = false, title: String = "") {
    self.init(value: value, style: ring ? .ring : .linear, title: title)
  }
  public init(value: Double?, style: Style, title: String = "") {
    self.value = value.map { min(1, max(0, $0.isFinite ? $0 : 0)) }
    self.style = style
    self.title = title
  }
  public var body: some View {
    VStack(spacing: 10) {
      if !title.isEmpty { Text(title).font(PulseTheme.TypeScale.action) }
      TimelineView(.animation(minimumInterval: 1 / 40, paused: reduced || value != nil)) { ctx in
        let t =
          reduced || value != nil
          ? 0 : ctx.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1.25) / 1.25
        if style == .linear {
          GeometryReader { g in
            Capsule().fill(PulseTheme.accent).frame(width: g.size.width * (value ?? 0.34))
              .offset(x: value == nil ? g.size.width * 0.33 * (1 - cos(t * 2 * Double.pi)) : 0)
          }.frame(height: 7).background(PulseTheme.raised, in: Capsule())
        } else if style == .ring, let value {
          ZStack {
            Circle().stroke(PulseTheme.raised, lineWidth: 6)
            Circle().trim(from: 0, to: value).stroke(
              PulseTheme.accent, style: StrokeStyle(lineWidth: 6, lineCap: .round)
            ).rotationEffect(.degrees(-90))
          }.frame(width: 42, height: 42)
        } else {
          ZStack {
            ForEach(0..<(style == .dots ? 3 : 4), id: \.self) { i in
              let wave = (1 + sin(t * Double.pi * 2 - Double(i) * 1.1)) * 0.5
              let activity = value != nil || reduced ? 0.5 : wave
              let opacity =
                value.map { min(1, max(0.16, $0 * (style == .dots ? 3 : 4) - Double(i))) }
                ?? (0.55 + activity * 0.45)
              Group {
                if style == .dots {
                  Circle().frame(width: 10, height: 10).offset(
                    x: CGFloat(i - 1) * 16, y: 8 - activity * 16)
                } else if style == .bars {
                  Capsule().frame(width: 7, height: 14 + activity * 24).offset(
                    x: (Double(i) - 1.5) * 12)
                } else if style == .ring {
                  Circle().trim(from: 0.025, to: 0.19).stroke(
                    style: StrokeStyle(lineWidth: 6, lineCap: .round)
                  ).frame(width: 40, height: 40).rotationEffect(.degrees(Double(i) * 90 + t * 360))
                } else {
                  Capsule().frame(width: 20, height: 7).offset(y: -16).rotationEffect(
                    .degrees(Double(i) * 90 + t * 360))
                }
              }.foregroundStyle(PulseTheme.accent).opacity(opacity)
            }
          }.frame(width: 60, height: 60)
        }
      }.id(style)
    }.pulseChange(value).pulseChange(style).accessibilityElement(children: .ignore)
      .accessibilityLabel(title.isEmpty ? "Progress" : title).accessibilityValue(
        value?.formatted(.percent) ?? "Loading")
  }
}
