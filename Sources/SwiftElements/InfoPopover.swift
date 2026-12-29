import SwiftUI

public struct InfoPopover<Trigger: View>: View {
  private let title: String
  private let message: String
  private let label: Trigger
  @State private var open = false
  public init(title: String, message: String, @ViewBuilder label: () -> Trigger) {
    self.title = title
    self.message = message
    self.label = label()
  }
  public var body: some View {
    Button {
      open = true
    } label: {
      label
    }.buttonStyle(TouchStyle()).popover(isPresented: $open) {
      VStack(alignment: .leading, spacing: 10) {
        Image(systemName: "info.circle").elementGlyph()
        Text(title).font(PulseTheme.TypeScale.title)
        Text(message).font(PulseTheme.TypeScale.detail).foregroundStyle(.secondary).fixedSize(
          horizontal: false, vertical: true)
        Button {
          open = false
        } label: {
          Text("Got it").elementAction()
        }.buttonStyle(TouchStyle())
      }
      .padding(22).frame(idealWidth: 295, maxWidth: 340).presentationCompactAdaptation(.popover)
    }
  }
}
