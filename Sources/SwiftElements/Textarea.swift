import SwiftUI

public struct Textarea: View {
  @Binding private var text: String
  private let placeholder: String
  private let limit: Int
  @FocusState private var focused: Bool
  public init(text: Binding<String>, placeholder: String = "Write a note…", limit: Int = 280) {
    self._text = text
    self.placeholder = placeholder
    self.limit = limit
  }
  public var body: some View {
    VStack(alignment: .trailing) {
      TextField(
        placeholder, text: Binding(get: { text }, set: { text = String($0.prefix(max(0, limit))) }),
        axis: .vertical
      ).focused($focused).lineLimit(4...9)
      HStack {
        Circle().trim(from: 0, to: min(1, CGFloat(text.count) / CGFloat(max(limit, 1)))).stroke(
          PulseTheme.accent, style: StrokeStyle(lineWidth: 2, lineCap: .round)
        ).rotationEffect(.degrees(-90)).background(Circle().stroke(PulseTheme.border, lineWidth: 2))
          .frame(width: 12, height: 12).accessibilityHidden(true)
        Text("\(text.count) / \(limit)").font(.caption.monospacedDigit()).foregroundStyle(
          PulseTheme.muted)
      }
    }.padding(.vertical, PulseTheme.Space.sm).inputFrame(focused)
  }
}
