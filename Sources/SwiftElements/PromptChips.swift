import SwiftUI

public struct PromptChips: View {
  private let prompts: [String]
  private let symbols: [String]
  private let columns: Int
  @Binding private var text: String
  @State private var appeared = false
  @State private var taps = 0
  @Environment(\.pulseReducedMotion) private var reduced
  public init(prompts: [String], text: Binding<String>, symbols: [String] = [], columns: Int = 0) {
    self.prompts = prompts
    _text = text
    self.symbols = symbols
    self.columns = max(0, min(columns, prompts.count))
  }
  private var suggestions: some View {
    ForEach(prompts.indices, id: \.self) { i in
      let picked = text == prompts[i]
      let tint = [PulseTheme.accent, Color.purple, Color.orange, Color.teal][i % 4]
      Button {
        taps += 1
        text = prompts[i]
      } label: {
        HStack(spacing: 7) {
          Image(
            systemName: picked ? "checkmark" : symbols.indices.contains(i) ? symbols[i] : "sparkles"
          )
          .font(.system(size: 12, weight: .semibold)).foregroundStyle(.white)
          .frame(width: 24, height: 24).background(
            (picked ? PulseTheme.accent : tint).gradient, in: Circle()
          )
          .symbolEffect(.bounce, value: reduced ? 0 : (picked ? taps : 0))
          Text(prompts[i]).font(.footnote.weight(.medium)).multilineTextAlignment(.leading)
            .lineLimit(columns == 0 ? 1 : 2).minimumScaleFactor(0.8)
        }.padding(.leading, 8).padding(.trailing, 12).padding(.vertical, 6)
          .frame(maxWidth: columns > 0 ? .infinity : nil, minHeight: 44, alignment: .leading)
          .foregroundStyle(picked ? PulseTheme.inverse : PulseTheme.ink)
          .background(picked ? PulseTheme.ink : PulseTheme.panel, in: Capsule())
          .overlay(Capsule().strokeBorder(PulseTheme.border))
          .shadow(color: .black.opacity(0.035), radius: 3, y: 2)
      }.buttonStyle(TouchStyle(scale: 0.93)).accessibilityAddTraits(picked ? .isSelected : [])
        .opacity(appeared || reduced ? 1 : 0).offset(y: appeared || reduced ? 0 : 10)
        .pulseChange(appeared, motion: PulseTheme.Motion.change.delay(0.045 * Double(min(8, i))))
    }
  }
  public var body: some View {
    Group {
      if columns > 0 {
        LazyVGrid(
          columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: columns), spacing: 8
        ) { suggestions }
      } else {
        ScrollView(.horizontal) {
          HStack(spacing: 8) { suggestions }.scrollTargetLayout().padding(.vertical, 4)
        }.scrollTargetBehavior(.viewAligned).scrollIndicators(.hidden)
      }
    }.onAppear { appeared = true }.pulseChange(prompts.firstIndex(of: text))
      .sensoryFeedback(.selection, trigger: taps)
  }
}
