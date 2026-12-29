import SwiftUI

public struct RatingInput: View {
  @Binding private var rating: Int
  private let maximum: Int

  @Environment(\.layoutDirection) private var direction
  @State private var width: CGFloat = 1
  public init(rating: Binding<Int>, maximum: Int = 5) {
    self._rating = rating
    self.maximum = maximum
  }
  public var body: some View {
    HStack(spacing: PulseTheme.Space.xs) {
      ForEach(0..<max(0, maximum), id: \.self) { i in
        Button {
          rating = i + 1
        } label: {
          Image(systemName: i < rating ? "star.fill" : "star").font(.title2).foregroundStyle(
            i < rating ? PulseTheme.accent : PulseTheme.muted
          )
          .symbolEffect(.bounce, value: i < rating).frame(
            width: PulseTheme.target, height: PulseTheme.target)
        }.buttonStyle(TouchStyle()).accessibilityLabel("\(i+1) stars").accessibilityAddTraits(
          i + 1 == rating ? .isSelected : [])
      }
    }.padding(.horizontal, 8).padding(.vertical, 6).background(PulseTheme.raised, in: Capsule())
      .contentShape(Rectangle()).onGeometryChange(for: CGFloat.self) {
        $0.size.width
      } action: {
        width = $0
      }
      .simultaneousGesture(
        DragGesture(minimumDistance: 6).onChanged { v in
          guard maximum > 0, abs(v.translation.width) > abs(v.translation.height) else { return }
          let x = direction == .leftToRight ? v.location.x : width - v.location.x
          rating = min(maximum, max(1, 1 + Int(x / max(1, width) * CGFloat(maximum))))
        }
      ).pulseChange(rating).sensoryFeedback(.selection, trigger: rating)
  }
}
