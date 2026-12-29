import SwiftUI

public struct FormSheet: View {
  private let title: String
  private let initial: String
  private let placeholder: String
  private let onSave: (String) -> Void
  @Environment(\.dismiss) private var dismiss
  @FocusState private var focused: Bool
  @State private var submitted = false
  @State private var draft = ""
  public init(
    title: String, initial: String = "", placeholder: String = "Name",
    onSave: @escaping (String) -> Void
  ) {
    self.title = title
    self.initial = initial
    self.placeholder = placeholder
    self.onSave = onSave
  }
  public var body: some View {

    DynamicHeightSheet {
      VStack(alignment: .leading, spacing: 18) {
        TrayHeader(title: title)
        VStack(alignment: .leading, spacing: 8) {
          Text(placeholder).font(.caption.weight(.medium)).foregroundStyle(PulseTheme.muted)
          HStack {
            Image(systemName: "pencil").foregroundStyle(PulseTheme.link)
            TextField(placeholder, text: $draft).focused($focused).onSubmit(save).submitLabel(.done)
            if !draft.isEmpty {
              Button {
                draft = ""
              } label: {
                Image(systemName: "xmark.circle.fill").foregroundStyle(PulseTheme.muted).frame(
                  minHeight: 44)
              }.accessibilityLabel("Clear")
            }
          }.elementInput()
          if cleaned.isEmpty {
            Text("Enter a value to continue.").font(.caption).foregroundStyle(PulseTheme.errorText)
          }
        }
        TrayButton(title: "Save changes", action: save).disabled(cleaned.isEmpty || submitted)
      }.padding(22)
    }.onAppear {
      draft = initial
      focused = true
    }
  }
  private var cleaned: String { draft.trimmingCharacters(in: .whitespacesAndNewlines) }
  private func save() {
    guard !submitted, !cleaned.isEmpty else { return }
    submitted = true
    dismiss()
    onSave(cleaned)
  }
}
