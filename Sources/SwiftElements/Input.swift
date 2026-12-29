import SwiftUI

public struct Input: View {
  @Binding private var text: String
  private let icon: String?
  private let placeholder: String
  private let onSubmit: () -> Void
  @FocusState private var focused: Bool
  public init(
    text: Binding<String>, placeholder: String = "Your name", icon: String? = nil,
    onSubmit: @escaping () -> Void = {}
  ) {
    self.icon = icon
    self._text = text
    self.placeholder = placeholder
    self.onSubmit = onSubmit
  }
  public var body: some View {
    HStack {
      if let icon { Image(systemName: icon).fieldGlyph() }
      TextField(placeholder, text: $text).focused($focused).onSubmit(onSubmit)
      if !text.isEmpty { FieldIcon("xmark.circle.fill", "Clear") { text = "" } }
    }.inputFrame(focused).pulseChange(text.isEmpty)
  }
}
