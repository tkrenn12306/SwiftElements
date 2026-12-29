import SwiftUI

public struct SideMenu<Content: View>: View {
  private let items: [PulseDestination]
  @Binding private var selection: Int
  @Binding private var open: Bool
  private let content: Content
  @GestureState private var offset: CGFloat = 0
  @Environment(\.layoutDirection) private var layout
  @Environment(\.pulseReducedMotion) private var reduced
  @Environment(\.isEnabled) private var enabled
  public init(
    items: [PulseDestination], selection: Binding<Int>, open: Binding<Bool>,
    @ViewBuilder content: () -> Content
  ) {
    self.items = items
    _selection = selection
    _open = open
    self.content = content()
  }
  private var navigation: some View {
    ScrollView {
      VStack(spacing: 6) {
        ForEach(items.indices, id: \.self) { i in
          Button {
            selection = i
            open = false
          } label: {
            HStack(spacing: 12) {
              NavigationGlyph(item: items[i], size: 17)
              Text(items[i].title).font(.subheadline.weight(.semibold)).lineLimit(1)
              Spacer(minLength: 0)
              if i == selection { Circle().fill(PulseTheme.accent).frame(width: 7, height: 7) }
            }.padding(.horizontal, 12).frame(height: 48)
              .foregroundStyle(i == selection ? PulseTheme.link : PulseTheme.ink)
              .background(
                i == selection ? PulseTheme.accent.opacity(0.13) : .clear,
                in: RoundedRectangle(cornerRadius: 15)
              )
              .contentShape(Rectangle())
          }.buttonStyle(TouchStyle()).navDestination(items[i], selected: i == selection)
        }
      }
    }.scrollBounceBehavior(.basedOnSize).scrollIndicators(.hidden)
      .frame(maxHeight: CGFloat(items.count) * 54)
      .padding(12)
  }
  public var body: some View {
    GeometryReader { geo in
      let width = min(264, max(1, geo.size.width * 0.73))
      let sign: CGFloat = layout == .rightToLeft ? -1 : 1
      let progress = min(1, max(0, (open ? 1 : 0) + offset / width))
      ZStack(alignment: .leading) {
        navigation.frame(width: width).opacity(progress).offset(
          x: reduced ? 0 : -sign * 18 * (1 - progress)
        )
        .allowsHitTesting(open).accessibilityHidden(!open)
        content.frame(maxWidth: .infinity, maxHeight: .infinity).background(PulseTheme.panel)
          .allowsHitTesting(!open).accessibilityHidden(open)
          .overlay { if open { Color.black.opacity(0.16).onTapGesture { open = false } } }
          .overlay(alignment: .topLeading) {
            Button {
              open.toggle()
            } label: {
              Image(systemName: open ? "xmark" : "line.3.horizontal").font(.headline).frame(
                width: 44, height: 44
              )
              .foregroundStyle(PulseTheme.ink).background(
                PulseTheme.panel.opacity(0.85), in: Circle()
              ).navChrome(Circle())
            }.padding(12).accessibilityLabel(open ? "Close menu" : "Open menu").disabled(
              items.isEmpty)
          }
          .clipShape(RoundedRectangle(cornerRadius: 24))
          .shadow(color: .black.opacity(Double(progress) * 0.14), radius: 14, x: -6)
          .scaleEffect(reduced ? 1 : 1 - 0.09 * progress, anchor: .leading).offset(
            x: sign * progress * width)
      }.background(PulseTheme.panel)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(
          RoundedRectangle(cornerRadius: 24).strokeBorder(PulseTheme.border).allowsHitTesting(false)
        )
        .contentShape(Rectangle())
        .simultaneousGesture(
          DragGesture(minimumDistance: 16)
            .updating($offset) { v, d, _ in
              if enabled && !items.isEmpty && abs(v.translation.width) > abs(v.translation.height) {
                d = v.translation.width * sign
              }
            }.onEnded { v in
              guard enabled, !items.isEmpty, abs(v.translation.width) > abs(v.translation.height)
              else { return }
              let delta = v.predictedEndTranslation.width * sign
              if abs(delta) > width * 0.25 { open = delta > 0 }
            }
        )
        .pulseChange(open, motion: PulseTheme.Motion.expand)
        .accessibilityAction(.escape) { open = false }
    }
  }
}
