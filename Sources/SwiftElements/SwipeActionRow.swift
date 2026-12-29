import SwiftUI

public struct SwipeActionRow<Content: View>: View {
  private let actions: [ButtonOption]
  private let destructiveLast: Bool
  private let fullSwipe: Bool
  private let content: Content
  @Environment(\.isEnabled) private var enabled
  @State private var open = false
  @State private var width: CGFloat = 300
  @Environment(\.layoutDirection) private var direction
  @GestureState(resetTransaction: Transaction(animation: PulseTheme.Motion.release)) private
    var drag: CGFloat = 0
  public init(
    actions: [ButtonOption], destructiveLast: Bool = false, fullSwipe: Bool = false,
    @ViewBuilder content: () -> Content
  ) {
    self.actions = actions
    self.destructiveLast = destructiveLast
    self.fullSwipe = fullSwipe
    self.content = content()
  }
  public var body: some View {
    let actionsWidth = min(width, CGFloat(actions.count) * 64)
    let distance = min(width, max(0, (open ? actionsWidth : 0) + drag))
    let commit = fullSwipe && !actions.isEmpty && drag > 0 && distance > width * 0.68
    content.frame(maxWidth: .infinity, minHeight: 52).background(PulseTheme.panel)
      .overlay { if open { Color.clear.contentShape(Rectangle()).onTapGesture { open = false } } }
      .offset(x: direction == .leftToRight ? -distance : distance)
      .background(alignment: .trailing) {
        HStack(spacing: 0) {
          ForEach(actions.indices, id: \.self) { i in
            let last = i == actions.count - 1
            if !commit || last {
              Button {
                open = false
                actions[i].action()
              } label: {
                VStack(spacing: 4) {
                  Image(systemName: actions[i].icon)
                  if distance > 48 {
                    Text(actions[i].title).font(.caption2.weight(.medium)).lineLimit(1)
                      .minimumScaleFactor(0.7)
                  }
                }.frame(maxWidth: .infinity, maxHeight: .infinity)
                  .contentShape(Rectangle())
              }
              .foregroundStyle(.white).background(
                (last && destructiveLast) || actions[i].role == .destructive
                  ? PulseTheme.danger : (i % 2 == 0 ? PulseTheme.deep : PulseTheme.accent)
              ).accessibilityLabel(actions[i].title)
            }
          }
        }.frame(width: distance).clipped().opacity(distance > 5 ? 1 : 0).accessibilityHidden(!open)
      }.clipShape(PulseTheme.shape)
      .onGeometryChange(for: CGFloat.self) {
        $0.size.width
      } action: {
        width = $0
      }
      .simultaneousGesture(
        DragGesture(minimumDistance: 16).updating($drag) { v, state, _ in
          if enabled && !actions.isEmpty && abs(v.translation.width) > abs(v.translation.height) {
            state = delta(v)
          }
        }.onEnded { v in
          guard enabled, !actions.isEmpty, abs(v.translation.width) > abs(v.translation.height)
          else { return }
          let final = (open ? actionsWidth : 0) + delta(v)
          if fullSwipe && delta(v) > 0 && final > width * 0.68 {
            open = false
            actions.last?.action()
          } else {
            open = final > actionsWidth * 0.45
          }
        }
      ).pulseChange(open).sensoryFeedback(.impact, trigger: commit) { _, new in new }
      .accessibilityActions {
        ForEach(actions) { action in Button(action.title) { action.action() } }
      }
  }
  private func delta(_ v: DragGesture.Value) -> CGFloat {
    direction == .leftToRight ? -v.translation.width : v.translation.width
  }
}
