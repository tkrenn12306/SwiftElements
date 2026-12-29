import SwiftUI

public struct PickerSheet: View {
  private let title: String
  private let options: [String]
  @Binding private var selection: Set<String>
  @Environment(\.dismiss) private var dismiss
  @State private var draft = Set<String>()
  @State private var query = ""
  public init(title: String, options: [String], selection: Binding<Set<String>>) {
    self.title = title
    var seen = Set<String>()
    self.options = options.filter { seen.insert($0).inserted }
    self._selection = selection
  }
  public var body: some View {

    let results = options.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) }
    VStack(spacing: 14) {
      TrayHeader(title: title)
      HStack(spacing: 10) {
        Image(systemName: "magnifyingglass").foregroundStyle(PulseTheme.muted)
        TextField("Search", text: $query).autocorrectionDisabled()
        if !query.isEmpty {
          Button {
            query = ""
          } label: {
            Image(systemName: "xmark.circle.fill").frame(height: 44)
          }.accessibilityLabel("Clear")
        }
      }.elementInput()
      ScrollView {
        LazyVStack(spacing: 4) {
          if results.isEmpty { Text("No matches").foregroundStyle(PulseTheme.muted).padding() }
          ForEach(results, id: \.self) { item in
            let picked = draft.contains(item)
            Button {
              if picked { draft.remove(item) } else { draft.insert(item) }
            } label: {
              HStack {
                Text(item).font(.subheadline.weight(.medium))
                Spacer()
                Image(systemName: picked ? "checkmark.circle.fill" : "circle").font(.title3)
                  .foregroundStyle(picked ? PulseTheme.accent : PulseTheme.muted).contentTransition(
                    .symbolEffect(.replace))
              }.padding(.horizontal, 14).frame(minHeight: 46).background(
                PulseTheme.accent.opacity(picked ? 0.1 : 0), in: RoundedRectangle(cornerRadius: 14)
              ).contentShape(Rectangle())
            }.accessibilityAddTraits(picked ? .isSelected : [])
          }
        }
      }.scrollDismissesKeyboard(.interactively)
      TrayButton(title: "Done (\(draft.count))") {
        selection = draft
        dismiss()
      }
    }.buttonStyle(TouchStyle()).foregroundStyle(PulseTheme.ink).padding(20).pulseChange(draft)
      .presentationCornerRadius(PulseTheme.sheetRadius).presentationDragIndicator(.visible)
      .presentationDetents([.height(466), .large]).onAppear { draft = selection }
  }
}
