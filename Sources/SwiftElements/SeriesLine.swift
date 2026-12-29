import SwiftUI

struct SeriesScale {
  let values: [Double]
  let low: Double
  let high: Double
  init(_ samples: [Double], baseline: Bool) {
    values = samples.map { $0.isFinite ? $0 : 0 }
    let bottom = values.min() ?? 0
    let top = values.max() ?? 0
    low = baseline ? min(0, bottom) : bottom
    high = baseline ? max(0, top) : top
  }
  func y(_ v: Double) -> Double {
    guard high > low else { return 0.5 }
    if (high - low).isInfinite { return (high / 2 - v / 2) / (high / 2 - low / 2) }
    return (high - v) / (high - low)
  }
  func x(_ i: Int, bars: Bool) -> Double {
    if bars { return (Double(i) + 0.5) / Double(max(1, values.count)) }
    return values.count < 2 ? 0.5 : Double(i) / Double(values.count - 1)
  }
}

// Interpolate normalized heights, including streams whose value domain changes.
private struct SampleHeights: VectorArithmetic {
  var values: [Double]
  static let zero = Self(values: [])
  static func + (a: Self, b: Self) -> Self {
    var result = a.values
    if b.values.count > result.count {
      result += Array(repeating: 0, count: b.values.count - result.count)
    }
    for i in b.values.indices { result[i] += b.values[i] }
    return Self(values: result)
  }
  static func - (a: Self, b: Self) -> Self {
    var negative = b
    negative.scale(by: -1)
    return a + negative
  }
  mutating func scale(by rhs: Double) { for i in values.indices { values[i] *= rhs } }
  var magnitudeSquared: Double { values.reduce(0) { $0 + $1 * $1 } }
}

private struct SeriesLine: Shape {
  var animatableData: SampleHeights
  let area: Bool
  init(scale: SeriesScale, area: Bool = false) {
    self.area = area
    animatableData = SampleHeights(values: scale.values.map(scale.y))
  }
  func path(in rect: CGRect) -> Path {
    var p = Path()
    let heights = animatableData.values
    guard heights.count > 1 else { return p }
    let dx = rect.width / Double(heights.count - 1)
    let ys = heights.map { rect.minY + rect.height * min(1, max(0, $0)) }
    // A horizontal tangent at each turning point keeps the curve inside the sampled range.
    func tangent(_ i: Int) -> Double {
      guard i > 0, i < ys.count - 1 else { return 0 }
      let a = ys[i] - ys[i - 1]
      let b = ys[i + 1] - ys[i]
      return a * b > 0 ? 2 * a * b / (a + b) : 0
    }
    p.move(to: CGPoint(x: rect.minX, y: ys[0]))
    for i in 1..<ys.count {
      let x = rect.minX + Double(i) * dx
      p.addCurve(
        to: CGPoint(x: x, y: ys[i]),
        control1: CGPoint(x: x - 2 * dx / 3, y: ys[i - 1] + tangent(i - 1) / 3),
        control2: CGPoint(x: x - dx / 3, y: ys[i] - tangent(i) / 3))
    }
    if area {
      p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
      p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
      p.closeSubpath()
    }
    return p
  }
}

/// Drawing only. Interaction, summaries and units belong to the host component.
struct SeriesPlot: View {
  let scale: SeriesScale
  var color = PulseTheme.accent
  var bars = false
  var grid = true
  var cursor: Int?
  var reference: Int?
  var average: Double?
  var spike: Int?
  var reveal = true
  @State private var entered = false
  @Environment(\.pulseReducedMotion) private var reduced

  var body: some View {
    GeometryReader { geo in
      let w = geo.size.width
      let h = geo.size.height
      let x = { (i: Int) in scale.x(i, bars: bars) * w }
      let y = { (i: Int) in scale.y(scale.values[i]) * h }
      ZStack(alignment: .topLeading) {
        if grid {
          Path { p in
            for i in 0...3 {
              let line = Double(i) * h / 3
              p.move(to: .init(x: 0, y: line))
              p.addLine(to: .init(x: w, y: line))
            }
          }.stroke(PulseTheme.border, style: .init(lineWidth: 0.8, dash: [3, 4]))
        }
        if bars {
          Canvas { ctx, size in
            let count = scale.values.count
            let zero = scale.y(0) * size.height
            let width = size.width / Double(max(count, 1)) * 0.72
            for i in scale.values.indices {
              let top = scale.y(scale.values[i]) * size.height
              let rect = CGRect(
                x: scale.x(i, bars: true) * size.width - width / 2, y: min(top, zero), width: width,
                height: max(1, abs(zero - top)))
              ctx.fill(
                Path(roundedRect: rect, cornerRadius: min(4, width / 3)),
                with: .color(
                  cursor == nil
                    ? PulseTheme.ink.opacity(0.82) : color.opacity(cursor == i ? 1 : 0.28)))
            }
          }
        } else {
          SeriesLine(scale: scale, area: true)
            .fill(
              LinearGradient(
                colors: [color.opacity(0.23), color.opacity(0.015)], startPoint: .top,
                endPoint: .bottom)
            )
            .id(scale.values.count)
            .opacity(entered || !reveal || reduced ? 1 : 0)
          SeriesLine(scale: scale).trim(from: 0, to: entered || !reveal || reduced ? 1 : 0)
            .stroke(color, style: .init(lineWidth: 2.5, lineCap: .round, lineJoin: .round)).id(
              -scale.values.count)
        }
        if let average {
          let y = min(1, max(0, scale.y(average))) * h
          Path { p in
            p.move(to: .init(x: 0, y: y))
            p.addLine(to: .init(x: w, y: y))
          }.stroke(color, style: .init(lineWidth: 1.6, dash: [4, 3]))
          Text("avg").font(.system(size: 10, weight: .bold)).foregroundStyle(.white)
            .padding(.horizontal, 6).frame(height: 18).background(PulseTheme.deep, in: Capsule())
            .position(x: w - 14, y: y)
        }
        if let spike, scale.values.indices.contains(spike) {
          Circle().fill(PulseTheme.signalRed).frame(width: 8, height: 8)
            .overlay(Circle().stroke(PulseTheme.panel, lineWidth: 2)).position(
              x: x(spike), y: y(spike))
          Text("Spike").font(.system(size: 11, weight: .medium)).padding(.horizontal, 7)
            .frame(height: 20).navSurface(Capsule()).position(
              x: max(20, min(w - 20, x(spike))), y: y(spike) - 19)
        }
        if let cursor, scale.values.indices.contains(cursor) {
          if let reference, scale.values.indices.contains(reference) {
            Rectangle().fill(color.opacity(0.09)).frame(
              width: abs(x(cursor) - x(reference)), height: h
            )
            .offset(x: min(x(cursor), x(reference)))
            Rectangle().fill(color.opacity(0.6)).frame(width: 1, height: h).position(
              x: x(reference), y: h / 2)
          }
          if grid && !bars && spike == nil {
            Rectangle().fill(color.opacity(0.48)).frame(width: 1, height: h).position(
              x: x(cursor), y: h / 2)
          }
          Circle().fill(color).frame(width: 9, height: 9)
            .overlay(Circle().stroke(PulseTheme.panel, lineWidth: 2))
            .background(Circle().fill(color.opacity(0.15)).frame(width: 21, height: 21))
            .position(x: x(cursor), y: y(cursor))
        }
      }.frame(width: w, height: h)
    }.padding(.horizontal, 6).padding(.vertical, 10)
      .onAppear {
        withAnimation(reveal && !reduced ? .smooth(duration: 0.65) : nil) { entered = true }
      }
      .accessibilityHidden(true)
  }
}

struct SeriesProbe: ViewModifier {
  let count: Int
  let bars: Bool
  @Binding var cursor: Int
  func body(content: Content) -> some View {
    content.overlay {
      GeometryReader { geo in
        let hit = { (x: CGFloat) in
          let fraction = max(0, min(1, (x - 6) / max(1, geo.size.width - 12)))
          cursor = max(
            0,
            min(
              count - 1,
              bars ? Int(fraction * Double(count)) : Int((fraction * Double(count - 1)).rounded())))
        }
        Color.clear.contentShape(Rectangle())
          .onTapGesture { hit($0.x) }
          .simultaneousGesture(
            DragGesture(minimumDistance: 6).onChanged {
              if abs($0.translation.width) > abs($0.translation.height) { hit($0.location.x) }
            })
      }
    }.sensoryFeedback(.selection, trigger: cursor)
      .accessibilityAdjustableAction { direction in
        let index = min(count - 1, max(0, cursor))
        cursor = min(count - 1, max(0, index + (direction == .increment ? 1 : -1)))
      }
  }
}
