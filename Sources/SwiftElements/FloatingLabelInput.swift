import SwiftUI

public struct FloatingLabelInput: View {
  @Binding private var text: String
  private let label: String
  private let invalid: Bool
  private let onFocusChange: (Bool) -> Void
  @Environment(\.pulseSize) private var metrics
  @ScaledMetric(relativeTo: .body) private var offset: CGFloat = 12
  @FocusState private var focused: Bool
  public init(
    text: Binding<String>, label: String, invalid: Bool = false,
    onFocusChange: @escaping (Bool) -> Void = { _ in }
  ) {
    self._text = text
    self.label = label
    self.invalid = invalid
    self.onFocusChange = onFocusChange
  }
  public var body: some View {
    let lifted = focused || !text.isEmpty
    ZStack(alignment: .leading) {
      Text(label).font(lifted ? .caption.weight(.semibold) : .body).foregroundStyle(
        invalid ? PulseTheme.errorText : focused ? PulseTheme.link : PulseTheme.muted
      )
      .offset(y: lifted ? -offset : 0).allowsHitTesting(false).accessibilityHidden(true)
      TextField("", text: $text).accessibilityLabel(label).focused($focused).padding(
        .top, lifted ? offset * 1.25 : 0)
    }.frame(minHeight: max(metrics.height - 8, lifted ? offset * 3.4 : 0)).inputFrame(
      focused, invalid: invalid
    ).contentShape(Rectangle())
      .onChange(of: focused) { onFocusChange(focused) }.onTapGesture { focused = true }.pulseChange(
        lifted)
  }
}
