import SwiftUI

public struct InlineEdit: View {
  @Binding private var text: String
  @FocusState private var focused: Bool
  @State private var editing = false
  @State private var draft = ""
  public init(text: Binding<String>) {
    self._text = text
  }
  public var body: some View {
    HStack {
      if editing {
        TextField("Edit", text: $draft).focused($focused).onSubmit(save)
        FieldIcon("xmark", "Cancel") { editing = false }
        FieldIcon("checkmark", "Save", action: save)
      } else {
        Button {
          draft = text
          editing = true
        } label: {
          HStack {
            Text(text.isEmpty ? "Add title" : text).font(PulseTheme.TypeScale.title)
            Spacer()
            Image(systemName: "pencil")
          }.frame(minHeight: PulseTheme.target).contentShape(Rectangle())
        }.buttonStyle(TouchStyle())
      }
    }.inputFrame(editing).pulseChange(editing).task(id: editing) { if editing { focused = true } }
  }
  private func save() {
    text = draft
    editing = false
  }
}
