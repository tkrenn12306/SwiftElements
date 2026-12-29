import SwiftUI
import UIKit

public struct CopyButton: View {
  @Environment(\.pulseReducedMotion) private var reduced
  private let text: String
  @State private var copied = false
  @State private var revision = 0

  public init(text: String) { self.text = text }

  public var body: some View {
    Button {
      UIPasteboard.general.string = text
      revision += 1
      copied = true
    } label: {
      Label(copied ? "Copied" : "Copy", systemImage: copied ? "checkmark" : "doc.on.doc")
        .contentTransition(reduced ? .opacity : .symbolEffect(.replace))
        .pulseSurface(copied ? .success : .neutral)
    }.buttonStyle(TouchStyle())
      .pulseChange(copied)
      .sensoryFeedback(.success, trigger: revision).task(id: revision) {
        guard copied else { return }
        try? await Task.sleep(for: .seconds(1.4))
        if !Task.isCancelled { copied = false }
      }
  }
}
