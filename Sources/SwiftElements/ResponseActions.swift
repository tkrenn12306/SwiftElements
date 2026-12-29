import SwiftUI

public struct ResponseActions: View {
  private let text: String
  @Binding private var rating: Bool?
  private let onRetry: () -> Void
  @State private var copied = false
  @State private var copyEvent = 0
  public init(text: String, rating: Binding<Bool?>, onRetry: @escaping () -> Void) {
    self.text = text
    self._rating = rating
    self.onRetry = onRetry
  }
  public var body: some View {
    HStack(spacing: 2) {
      Button {
        UIPasteboard.general.string = text
        copied = true
        copyEvent += 1
      } label: {
        Image(systemName: copied ? "checkmark" : "doc.on.doc").tileIcon(PulseTheme.target)
      }.accessibilityLabel("Copy")
      ForEach([true, false], id: \.self) { up in
        Button {
          rating = rating == up ? nil : up
        } label: {
          Image(
            systemName: (up ? "hand.thumbsup" : "hand.thumbsdown") + (rating == up ? ".fill" : "")
          ).tileIcon(PulseTheme.target)
        }.accessibilityLabel(up ? "Helpful" : "Not helpful").accessibilityAddTraits(
          rating == up ? .isSelected : [])
      }
      ShareLink(item: text) { Image(systemName: "square.and.arrow.up").tileIcon(PulseTheme.target) }
        .accessibilityLabel("Share")
      Button(action: onRetry) { Image(systemName: "arrow.clockwise").tileIcon(PulseTheme.target) }
        .accessibilityLabel("Regenerate")
    }.buttonStyle(TouchStyle()).foregroundStyle(PulseTheme.muted).pulseChange(rating)
      .sensoryFeedback(.selection, trigger: rating)
      .task(id: copyEvent) {
        if copied {
          do { try await Task.sleep(for: .seconds(1.3)) } catch { return }
          copied = false
        }
      }
  }
}
