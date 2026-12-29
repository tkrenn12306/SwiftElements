import SwiftUI

public struct ExpandableText: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  private let lines: Int
  private let more, less: String
  @State private var open = false
  @State private var full: CGFloat = 0
  @State private var clamped: CGFloat = 0
  public init(
    _ text: String, lines: Int = 3, more: String = "Read more", less: String = "Show less"
  ) {
    self.text = text
    self.lines = max(1, lines)
    self.more = more
    self.less = less
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Text(text).fixedSize(horizontal: false, vertical: true)
        .frame(height: !open && clamped > 0 ? clamped : nil, alignment: .top).clipped()
        .mask {
          LinearGradient(
            stops: [
              .init(color: .black, location: max(0, 1 - 1 / Double(lines))),
              .init(
                color: open || full <= clamped + 0.5 ? .black : .black.opacity(0.14), location: 1),
            ], startPoint: .top, endPoint: .bottom)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
          ZStack {
            measurement(nil, height: $full)
            measurement(lines, height: $clamped)
          }.hidden().accessibilityHidden(true)
        }
      if full > clamped + 0.5 {
        Button {
          open.toggle()
        } label: {
          HStack(spacing: 6) {
            Text(open ? less : more)
            Image(systemName: "chevron.down").rotationEffect(.degrees(open ? 180 : 0))
          }.font(PulseTheme.TypeScale.action).frame(minHeight: 44)
            .foregroundStyle(PulseTheme.link)
        }.buttonStyle(TouchStyle())
      }
    }.animation(reduced ? nil : PulseTheme.Motion.expand, value: open)
      .onChange(of: text) { open = false }
  }
  private func measurement(_ limit: Int?, height: Binding<CGFloat>) -> some View {
    Text(text).lineLimit(limit).fixedSize(horizontal: false, vertical: true)
      .onGeometryChange(for: CGFloat.self) {
        $0.size.height
      } action: {
        height.wrappedValue = $0
      }
  }
}
