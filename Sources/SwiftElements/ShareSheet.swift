import SwiftUI

public struct ShareSheet: View {
  @State private var presenting = false
  @State private var copied = false
  @Environment(\.dismiss) private var dismiss
  private let text: String
  private let url: URL?
  private let onComplete: (Bool) -> Void

  public init(text: String, url: URL? = nil, onComplete: @escaping (Bool) -> Void = { _ in }) {
    self.text = text
    self.url = url
    self.onComplete = onComplete
  }
  public var body: some View {

    DynamicHeightSheet {
      VStack(alignment: .leading, spacing: 16) {
        TrayHeader(title: "Share")
        HStack(spacing: 12) {
          Image(systemName: "doc.text").elementGlyph(size: 44)
          VStack(alignment: .leading, spacing: 4) {
            Text(text).font(PulseTheme.TypeScale.action).lineLimit(2)
            if let url {
              Text(url.absoluteString).font(.caption).lineLimit(1).truncationMode(.middle)
                .foregroundStyle(PulseTheme.muted)
            }
          }
          Spacer(minLength: 0)
        }.padding(12).background(PulseTheme.canvas, in: PulseTheme.shape)
        Button {
          UIPasteboard.general.string = url?.absoluteString ?? text
          copied = true
        } label: {
          Label(
            copied ? "Copied" : url == nil ? "Copy text" : "Copy link",
            systemImage: copied ? "checkmark" : "doc.on.doc"
          ).font(PulseTheme.TypeScale.action).frame(maxWidth: .infinity, minHeight: 46).background(
            PulseTheme.raised, in: PulseTheme.shape)
        }
        .buttonStyle(TouchStyle()).sensoryFeedback(.success, trigger: copied)
        TrayButton(title: "Share…") { presenting = true }
      }.padding(22)
    }.sheet(isPresented: $presenting) {
      ActivityPresenter(text: text, url: url) { completed in
        presenting = false
        if completed { dismiss() }
        onComplete(completed)
      }.presentationDetents([.medium, .large])
    }
  }
}
private struct ActivityPresenter: UIViewControllerRepresentable {
  let text: String
  let url: URL?
  let onComplete: (Bool) -> Void
  func makeUIViewController(context: Context) -> UIActivityViewController {
    var items: [Any] = [text]
    if let url { items.append(url) }
    let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
    controller.completionWithItemsHandler = { _, completed, _, _ in onComplete(completed) }
    return controller
  }
  func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
