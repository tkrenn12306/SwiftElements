import SwiftUI

public struct ExpandableCard<First: View, Second: View>: View {
  private let header: First
  private let details: Second
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var expanded = false
  public init(@ViewBuilder header: () -> First, @ViewBuilder details: () -> Second) {
    self.header = header()
    self.details = details()
  }
  public var body: some View {
    Card {
      VStack(alignment: .leading, spacing: PulseTheme.Space.lg) {
        Button {
          expanded.toggle()
        } label: {
          HStack {
            header
            Spacer()
            Image(systemName: "chevron.down").rotationEffect(.degrees(expanded ? 180 : 0))
              .font(.subheadline.bold()).frame(width: 32, height: 32).background(
                PulseTheme.raised, in: Circle())
          }.frame(minHeight: 44).contentShape(Rectangle())
        }.buttonStyle(TouchStyle()).accessibilityValue(expanded ? "Expanded" : "Collapsed")
        if expanded {
          Divider()
          details.transition(.opacity.combined(with: .move(edge: .top)))
        }
      }
    }.animation(reduced ? nil : PulseTheme.Motion.expand, value: expanded)
  }
}
