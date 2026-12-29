import SwiftUI

public struct EmojiInput: View {
  @Binding private var selection: String
  private let options: [String]

  public init(
    selection: Binding<String>,
    options: [String] = ["😍", "🥳", "✨", "🤍", "👋", "😎", "🔥", "😊", "🎧", "🚀", "🍀", "🌊"]
  ) {
    self._selection = selection
    self.options = options
  }
  public var body: some View {
    VStack(spacing: 14) {
      Text(selection.isEmpty ? "＋" : selection).font(.system(size: 48)).padding(12).background(
        PulseTheme.raised, in: Circle()
      ).id(selection).transition(
        .scale.combined(with: .opacity))
      LazyVGrid(columns: [GridItem(.adaptive(minimum: 42))]) {
        ForEach(options, id: \.self) { emoji in
          Button {
            selection = emoji
          } label: {
            Text(emoji).font(.title2).frame(width: PulseTheme.target, height: PulseTheme.target)
              .background(
                selection == emoji ? PulseTheme.accent.opacity(0.2) : .clear, in: Circle())
          }.buttonStyle(TouchStyle()).accessibilityAddTraits(selection == emoji ? .isSelected : [])
        }
      }
    }.pulseChange(selection).sensoryFeedback(.selection, trigger: selection)
  }
}
