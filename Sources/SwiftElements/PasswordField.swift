import SwiftUI

public struct PasswordField: View {
  @Binding private var text: String
  private let placeholder: String
  @FocusState private var focused: Bool
  @State private var visible = false
  @Environment(\.scenePhase) private var phase
  public init(text: Binding<String>, placeholder: String = "Password") {
    self._text = text
    self.placeholder = placeholder
  }
  public var body: some View {
    HStack {
      Image(systemName: "lock").fieldGlyph().accessibilityHidden(true)
      Group {
        if visible {
          TextField(placeholder, text: $text)
        } else {
          SecureField(placeholder, text: $text)
        }
      }.focused($focused).autocorrectionDisabled().textInputAutocapitalization(.never)
        .privacySensitive()
      FieldIcon(visible ? "eye.slash" : "eye", visible ? "Hide password" : "Show password") {
        let restore = focused
        visible.toggle()
        if restore {
          Task { @MainActor in
            await Task.yield()
            focused = true
          }
        }
      }
    }.inputFrame(focused).onChange(of: phase) { if phase != .active { visible = false } }
      .onDisappear { visible = false }
  }
}
