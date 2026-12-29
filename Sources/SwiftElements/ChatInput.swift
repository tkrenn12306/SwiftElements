import SwiftUI

public struct ChatInput: View {
  @Binding private var text: String
  private let onSend: (String) -> Void
  @FocusState private var focused: Bool
  public init(text: Binding<String>, onSend: @escaping (String) -> Void) {
    self._text = text
    self.onSend = onSend
  }
  public var body: some View {
    HStack(alignment: .bottom) {
      TextField("Message", text: $text, axis: .vertical).focused($focused).lineLimit(1...6).padding(
        .vertical, 10)
      Button {
        let message = text.inputTrimmed
        guard !message.isEmpty else { return }
        text = ""
        onSend(message)
      } label: {
        Image(systemName: "arrow.up").font(PulseTheme.TypeScale.title).frame(width: 44, height: 44)
          .foregroundStyle(
            PulseTheme.inverse
          ).background(PulseTheme.ink, in: Circle())
      }.buttonStyle(TouchStyle()).accessibilityLabel("Send").disabled(text.inputTrimmed.isEmpty)
    }.inputFrame(focused).pulseChange(text.inputTrimmed.isEmpty)
  }
}
