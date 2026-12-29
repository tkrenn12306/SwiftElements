import SwiftUI

public struct BottomActionBar: View {
  private let options: [ButtonOption]
  @State private var last: Int?
  @State private var activation = 0
  public init(options: [ButtonOption]) { self.options = options }
  public var body: some View {
    if !options.isEmpty {
      ViewThatFits(in: .horizontal) {
        row
        ScrollView(.horizontal) { row }.scrollIndicators(.hidden)
      }.padding(6).background(PulseTheme.panel, in: RoundedRectangle(cornerRadius: 23))
        .navChrome(RoundedRectangle(cornerRadius: 23)).sensoryFeedback(
          .selection, trigger: activation
        )
        .task(id: activation) {
          guard activation > 0 else { return }
          do {
            try await Task.sleep(for: .milliseconds(900))
            last = nil
          } catch {}
        }
    }
  }
  private var row: some View {
    HStack(spacing: 4) {
      ForEach(options.indices, id: \.self) { i in
        let item = options[i]
        let tint = item.role == .destructive ? PulseTheme.errorText : PulseTheme.link
        Button(role: item.role) {
          last = i
          activation += 1
          item.action()
        } label: {
          VStack(spacing: 5) {
            Image(systemName: last == i ? "checkmark" : item.icon).font(
              .system(size: 18, weight: .semibold)
            ).contentTransition(.symbolEffect(.replace))
            Text(item.title).font(.caption.weight(.medium)).lineLimit(1).minimumScaleFactor(0.8)
          }.frame(minWidth: 56, maxWidth: .infinity, minHeight: 58)
            .foregroundStyle(last == i || item.role == .destructive ? tint : PulseTheme.ink)
            .background(
              last == i ? tint.opacity(0.1) : Color.clear, in: RoundedRectangle(cornerRadius: 17)
            ).contentShape(Rectangle())
        }.buttonStyle(TouchStyle()).accessibilityLabel(item.title)
      }
    }.pulseChange(last)
  }
}
