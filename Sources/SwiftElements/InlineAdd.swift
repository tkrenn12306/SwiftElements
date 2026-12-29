import SwiftUI

public struct InlineAdd: View {
  private let placeholder: String
  private let onAdd: (String) -> Void
  @State private var open = false
  @State private var draft = ""
  @FocusState private var focused: Bool
  public init(placeholder: String = "New item", onAdd: @escaping (String) -> Void) {
    self.placeholder = placeholder
    self.onAdd = onAdd
  }
  public var body: some View {
    HStack {
      if open {
        TextField(placeholder, text: $draft).focused($focused).submitLabel(.next).onSubmit {
          save(continueAdding: true)
        }.elementInput()
        Button {
          open = false
          draft = ""
        } label: {
          Image(systemName: "xmark").tileIcon(44)
        }.accessibilityLabel("Cancel")
        Button(action: { save() }) { Image(systemName: "checkmark").tileIcon(44).pulseOption() }
          .accessibilityLabel("Save").disabled(trimmed.isEmpty)
      } else {
        Button {
          open = true
        } label: {
          Label(placeholder, systemImage: "plus.circle.fill").font(PulseTheme.TypeScale.action)
            .foregroundStyle(PulseTheme.link)
            .frame(
              maxWidth: .infinity, minHeight: PulseTheme.target, alignment: .leading)
        }
      }
    }.buttonStyle(TouchStyle()).pulseChange(open).task(id: open) { focused = open }
  }
  private var trimmed: String { draft.trimmingCharacters(in: .whitespacesAndNewlines) }
  private func save(continueAdding: Bool = false) {
    guard !trimmed.isEmpty else { return }
    onAdd(trimmed)
    draft = ""
    open = continueAdding
    focused = continueAdding
  }
}
