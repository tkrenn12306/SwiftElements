import SwiftUI

public struct ScrollProgress<Content: View>: View {
  private let content: Content
  @State private var progress = 0.0
  private let title: String?
  public init(title: String? = nil, @ViewBuilder content: () -> Content) {
    self.content = content()
    self.title = title
  }
  public var body: some View {
    VStack(spacing: 12) {
      VStack(spacing: 10) {
        if let title {
          HStack {
            Text(title).font(PulseTheme.TypeScale.title)
            Spacer()
            Text(progress, format: .percent.precision(.fractionLength(0))).font(
              .caption.bold().monospacedDigit()
            )
            .foregroundStyle(PulseTheme.link).contentTransition(.numericText())
          }
        }
        GeometryReader { geo in
          Capsule().fill(
            LinearGradient(
              colors: [PulseTheme.deep, PulseTheme.accent], startPoint: .leading,
              endPoint: .trailing)
          )
          .frame(width: geo.size.width * progress)
        }.frame(height: 5).background(PulseTheme.raised, in: Capsule())
      }.accessibilityElement(children: .ignore).accessibilityLabel(title ?? "Reading progress")
        .accessibilityValue(progress.formatted(.percent.precision(.fractionLength(0))))
      ScrollView {
        content.frame(maxWidth: .infinity)
          .onGeometryChange(for: Double.self) { proxy in
            guard let viewport = proxy.bounds(of: .scrollView) else { return 0 }
            let travel = proxy.size.height - viewport.height
            return travel > 0 ? min(1, max(0, viewport.minY / travel)) : 1
          } action: {
            progress = $0
          }
      }.scrollIndicators(.hidden)
    }
  }
}
