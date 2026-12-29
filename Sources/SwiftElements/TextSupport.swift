import SwiftUI

/// Wraps independent animated words without breaking a word across rows.
struct WordRows: Layout {
  var gap: CGFloat = 5
  var leading: CGFloat = 6

  private func layout(_ proposal: ProposedViewSize, _ views: Subviews) -> ([CGPoint], CGSize) {
    let limit = proposal.width ?? .infinity
    var x: CGFloat = 0
    var y: CGFloat = 0
    var height: CGFloat = 0
    var width: CGFloat = 0
    var points = [CGPoint]()
    for child in views {
      let size = child.sizeThatFits(ProposedViewSize(width: proposal.width, height: nil))
      if x > 0 && x + size.width > limit {
        x = 0
        y += height + leading
        height = 0
      }
      points.append(.init(x: x, y: y))
      width = max(width, x + size.width)
      height = max(height, size.height)
      x += size.width + gap
    }
    return (points, CGSize(width: width, height: y + height))
  }

  func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
    layout(proposal, subviews).1
  }

  func placeSubviews(
    in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()
  ) {
    let points = layout(proposal, subviews).0
    for (child, point) in zip(subviews, points) {
      child.place(
        at: .init(x: bounds.minX + point.x, y: bounds.minY + point.y),
        proposal: .init(width: proposal.width, height: nil))
    }
  }
}

extension View {
  func spokenText(_ text: String) -> some View {
    accessibilityElement(children: .ignore).accessibilityLabel(Text(verbatim: text))
  }
}

func unit(_ x: Double) -> Double { min(1, max(0, x)) }

/// Finite animation clock. Stop scheduling frames once the last glyph settles.
struct TextProgress<Content: View>: View {
  let duration: Double
  @ViewBuilder let content: (Double) -> Content
  @State private var start = Date()
  @State private var finished = false
  @Environment(\.pulseReducedMotion) private var reduced

  var body: some View {
    TimelineView(.animation(minimumInterval: 1 / 30, paused: reduced || finished)) { frame in
      content(
        reduced || finished ? 1 : unit(frame.date.timeIntervalSince(start) / max(0.01, duration)))
    }.task(id: reduced ? 0 : duration) {
      guard !reduced else {
        finished = true
        return
      }
      start = Date()
      finished = false
      do {
        try await Task.sleep(for: .seconds(max(0.01, duration)))
        finished = true
      } catch {}
    }
  }
}

struct LetterRow<Glyph: View>: View {
  let text: String
  @ViewBuilder let glyph: (Int, String) -> Glyph

  var body: some View {
    HStack(spacing: 0) {
      ForEach(Array(text.enumerated()), id: \.offset) { i, letter in
        glyph(i, String(letter))
      }
    }.lineLimit(1).minimumScaleFactor(0.5).spokenText(text)
  }
}
