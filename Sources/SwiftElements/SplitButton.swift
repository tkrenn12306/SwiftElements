import SwiftUI

public struct SplitButton: View {
  @Environment(\.pulseSize) private var metrics
  private let options: [ButtonOption]
  private let title: String
  private let action: () -> Void

  public init(_ title: String = "Publish", options: [ButtonOption], action: @escaping () -> Void) {
    self.options = options
    self.title = title
    self.action = action
  }

  public var body: some View {
    HStack(spacing: 0) {
      Button(action: action) {
        Label(title, systemImage: "paperplane").labelStyle(PulseLabel()).pulseFrame().frame(
          minHeight: 44
        ).contentShape(Rectangle())
      }
      Rectangle().fill(PulseTheme.inverse.opacity(0.24)).frame(width: 1, height: 24)
      Menu {
        ForEach(options) { item in
          Button(item.title, systemImage: item.icon, role: item.role, action: item.action)
        }
      } label: {
        Image(systemName: "chevron.down").tileIcon(max(44, metrics.height)).foregroundStyle(
          PulseTheme.inverse
        ).accessibilityLabel("More options")
      }.disabled(options.isEmpty)
    }.buttonStyle(TouchStyle()).foregroundStyle(PulseTheme.inverse).font(metrics.label)
      .background(PulseTheme.ink, in: metrics.shape)
  }
}
