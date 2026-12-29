import SwiftUI

public struct FloatingActionButton: View {
  private let options: [ButtonOption]
  @State private var open = false
  @Environment(\.pulseReducedMotion) private var reduced

  public init(options: [ButtonOption]) {
    self.options = options
  }

  public var body: some View {
    VStack(alignment: .trailing, spacing: 9) {
      if open {
        ForEach(options.indices, id: \.self) { i in
          let option = options[i]
          Button(role: option.role) {
            open = false
            option.action()
          } label: {
            HStack(spacing: 10) {
              Text(option.title).font(PulseTheme.TypeScale.action)
              Image(systemName: option.icon).font(.system(size: 16, weight: .semibold)).frame(
                width: 30, height: 30
              )
              .foregroundStyle(PulseTheme.link).background(
                PulseTheme.accent.opacity(0.11), in: Circle())
            }.padding(.leading, 16).padding(.trailing, 7).frame(minHeight: 44).foregroundStyle(
              PulseTheme.ink
            )
            .background(PulseTheme.panel, in: Capsule()).overlay(
              Capsule().strokeBorder(PulseTheme.border)
            )
            .shadow(color: .black.opacity(0.09), radius: 7, y: 3)
          }.transition(
            reduced
              ? .opacity
              : .offset(x: 12, y: 26).combined(with: .scale(scale: 0.36, anchor: .bottomTrailing))
                .combined(with: .opacity)
                .animation(PulseTheme.Motion.expand.delay(Double(options.count - i) * 0.045)))
        }
      }
      Button {
        open.toggle()
      } label: {
        Image(systemName: "plus").rotationEffect(.degrees(open ? 45 : 0)).tileIcon(56)
          .foregroundStyle(open ? .white : PulseTheme.inverse).background(
            open ? PulseTheme.deep : PulseTheme.ink, in: Circle()
          )
          .shadow(color: .black.opacity(0.2), radius: 9, y: 5)
      }.accessibilityLabel(open ? "Close" : "Add").disabled(options.isEmpty)
    }.buttonStyle(TouchStyle()).pulseChange(open, motion: PulseTheme.Motion.expand)
      .accessibilityAction(.escape) { open = false }
  }
}
