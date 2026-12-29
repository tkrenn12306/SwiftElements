import SwiftUI

public struct SensitiveText: View {
  private let text: String
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var visible = false
  @Environment(\.scenePhase) private var scenePhase
  public init(_ text: String) {
    self.text = text
  }
  public var body: some View {
    Button {
      visible.toggle()
    } label: {
      HStack(spacing: 14) {
        Text(visible ? text : "••••••••").id(visible).transition(.blurReplace)
        Image(systemName: visible ? "eye.slash" : "eye").font(.body).frame(width: 44, height: 44)
          .background(PulseTheme.raised, in: Circle()).contentTransition(.symbolEffect(.replace))
      }.frame(minHeight: PulseTheme.target).foregroundStyle(PulseTheme.ink)
    }.buttonStyle(TouchStyle()).pulseChange(visible).privacySensitive().sensoryFeedback(
      .selection, trigger: visible
    )
    .accessibilityLabel(visible ? "Hide value" : "Show value")
    .accessibilityValue(visible ? text : "Hidden")
    .onChange(of: scenePhase) { if scenePhase != .active { visible = false } }
    .onDisappear { visible = false }
  }
}
