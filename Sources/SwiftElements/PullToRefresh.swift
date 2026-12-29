import SwiftUI

public struct PullToRefresh<Content: View>: View {
  private let onRefresh: @MainActor () async -> Void
  private let content: Content
  @State private var refreshing = false
  @State private var pull: CGFloat = 0
  public init(onRefresh: @escaping @MainActor () async -> Void, @ViewBuilder content: () -> Content)
  {
    self.onRefresh = onRefresh
    self.content = content()
  }
  public var body: some View {
    ScrollView {
      VStack(spacing: 0) {
        if refreshing {
          Label("Refreshing", systemImage: "arrow.triangle.2.circlepath").font(
            PulseTheme.TypeScale.eyebrow
          )
          .foregroundStyle(PulseTheme.accent).padding(10).transition(.opacity)
        }
        content
      }.frame(maxWidth: .infinity)
        .onGeometryChange(for: CGFloat.self) {
          max(0, $0.frame(in: .scrollView).minY)
        } action: {
          pull = $0
        }
        .overlay(alignment: .top) {
          if !refreshing {
            Image(systemName: "arrow.down").font(PulseTheme.TypeScale.eyebrow).rotationEffect(
              .degrees(min(180, pull * 2))
            ).opacity(min(1, pull / 50)).offset(y: -20)
          }
        }
    }.scrollIndicators(.hidden).tint(PulseTheme.accent).scrollBounceBehavior(.always).refreshable {
      await refresh()
    }.pulseChange(refreshing)
      .accessibilityAction(named: "Refresh") { Task { await refresh() } }
  }
  private func refresh() async {
    guard !refreshing else { return }
    refreshing = true
    await onRefresh()
    refreshing = false
  }
}
