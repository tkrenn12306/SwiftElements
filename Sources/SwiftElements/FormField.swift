import SwiftUI

public struct FormField: View {
  @Binding private var text: String
  private let label: String
  private let hint: String
  private let limit: Int
  public enum Validation: Sendable {
    case onBlur, live
    case manual(Bool)
  }
  @State private var touched = false
  private let validation: Validation
  private var shouldValidate: Bool {
    switch validation {
    case .onBlur: touched
    case .live: true
    case .manual(let show): show
    }
  }
  private let validate: (String) -> String?

  public init(
    text: Binding<String>, label: String, hint: String = "", limit: Int = 40,
    validation: Validation = .onBlur, validate: @escaping (String) -> String? = { _ in nil }
  ) {
    self._text = text
    self.label = label
    self.hint = hint
    self.limit = max(0, limit)
    self.validation = validation
    self.validate = validate
  }
  public var body: some View {
    let error = shouldValidate ? validate(text) : nil
    VStack(alignment: .leading, spacing: 7) {
      FloatingLabelInput(
        text: Binding(get: { text }, set: { text = String($0.prefix(max(0, limit))) }),
        label: label, invalid: error != nil
      ) { focused in if !focused { touched = true } }
      .onSubmit { touched = true }.accessibilityHint(error ?? hint)
      HStack(alignment: .firstTextBaseline) {
        Text(error ?? hint).foregroundStyle(error == nil ? PulseTheme.muted : PulseTheme.errorText)
        Spacer()
        Text("\(text.count)/\(limit)").monospacedDigit().foregroundStyle(
          text.count == limit ? PulseTheme.link : PulseTheme.muted
        ).contentTransition(.numericText())
      }.font(PulseTheme.TypeScale.caption).padding(.horizontal, 6)
    }.pulseChange(error)
  }
}
