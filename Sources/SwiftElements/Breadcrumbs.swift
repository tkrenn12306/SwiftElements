import SwiftUI

public struct Breadcrumbs: View {
  private let titles: [String]
  @Binding private var selection: Int
  @Environment(\.pulseReducedMotion) private var reduced
  @Namespace private var current
  public init(titles: [String], selection: Binding<Int>) {
    self.titles = titles
    _selection = selection
  }
  public var body: some View {
    let active = min(max(0, selection), max(0, titles.count - 1))
    ScrollViewReader { reader in
      ScrollView(.horizontal) {
        HStack(spacing: 2) {
          ForEach(titles.indices, id: \.self) { i in
            if i > 0 {
              Image(systemName: "chevron.forward").font(.system(size: 10, weight: .bold))
                .foregroundStyle(PulseTheme.muted.opacity(0.6))
            }
            Button {
              selection = i
            } label: {
              HStack(spacing: 5) {
                if i == 0 { Image(systemName: "folder.fill").font(.caption) }
                Text(titles[i]).font(.subheadline.weight(.medium))
              }.padding(.horizontal, 9).frame(minHeight: 44)
                .foregroundStyle(i == active ? PulseTheme.link : PulseTheme.muted)
                .background {
                  if i == active {
                    Capsule().fill(PulseTheme.accent.opacity(0.12)).padding(.vertical, 5)
                      .matchedGeometryEffect(id: "current", in: current)
                  }
                }
            }.buttonStyle(TouchStyle()).accessibilityAddTraits(active == i ? .isSelected : []).id(i)
          }
        }
      }.scrollIndicators(.hidden).pulseChange(active).onChange(of: active, initial: true) {
        withAnimation(reduced ? nil : PulseTheme.Motion.change) {
          reader.scrollTo(active, anchor: .center)
        }
      }
    }
  }
}
