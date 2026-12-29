import SwiftUI

public struct MentionField: View {
  @Binding private var text: String
  private let prompt: String?
  private let people: [String]
  private let onPick: (String) -> Void

  public init(
    text: Binding<String>, people: [String], prompt: String? = nil,
    onPick: @escaping (String) -> Void = { _ in }
  ) {
    self._text = text
    self.people = people
    self.prompt = prompt
    self.onPick = onPick
  }
  public var body: some View {
    MentionEditor(text: $text, people: people, channels: [], prompt: prompt, onPick: onPick)
  }
}
