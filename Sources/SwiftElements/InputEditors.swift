import SwiftUI

struct CodeBoxes: View {
  @Binding var code: String
  let length: Int
  @Environment(\.pulseSize) private var metrics
  let secure: Bool
  let onComplete: (String) -> Void
  @FocusState private var focused: Bool
  var body: some View {
    let count = min(12, max(1, length))
    let digits = Array(code)
    ZStack {
      Group {
        if secure {
          SecureField("PIN", text: binding(count)).privacySensitive()
        } else {
          TextField("Verification code", text: binding(count)).textContentType(.oneTimeCode)
        }
      }.keyboardType(.numberPad).focused($focused).opacity(0.02)
      HStack(spacing: 6) {
        ForEach(0..<count, id: \.self) { i in
          let selected = focused && i == min(digits.count, count - 1)
          ZStack {
            metrics.shape.fill(selected ? PulseTheme.accent.opacity(0.065) : PulseTheme.panel)
              .shadow(color: .black.opacity(0.06), radius: 4, y: 2)
            metrics.shape.strokeBorder(
              selected ? PulseTheme.accent : PulseTheme.border, lineWidth: selected ? 1.5 : 1)
            if i < digits.count {
              if secure {
                Circle().fill(PulseTheme.ink).frame(width: 12, height: 12).transition(.scale)
              } else {
                Text(String(digits[i])).font(.title2.bold().monospacedDigit()).transition(
                  .blurReplace)
              }
            } else if secure {
              Circle().fill(selected ? PulseTheme.accent : PulseTheme.border).frame(
                width: 9, height: 9)
            } else if selected {
              Capsule().fill(PulseTheme.accent).frame(width: 2, height: 22)
            }
          }.frame(maxWidth: metrics.height + 6).frame(height: max(44, metrics.height + 12))
            .padding(.leading, !secure && count == 6 && i == 3 ? 5 : 0)
        }
      }.pulseChange(code.count).pulseChange(focused).accessibilityHidden(true)
    }.contentShape(Rectangle()).onTapGesture { focused = true }
  }
  private func binding(_ count: Int) -> Binding<String> {
    Binding(
      get: { code },
      set: { newValue in
        let next = String(newValue.inputDigits.prefix(count))
        guard next != code else { return }
        code = next
        if next.count == count {
          focused = false
          onComplete(next)
        }
      })
  }
}

struct TokenEditor: View {
  @Binding var tokens: [String]
  let tags: Bool
  var limit: Int? = nil
  let placeholder: String
  @State private var draft = ""
  @FocusState private var focused: Bool
  var body: some View {
    VStack(alignment: .leading, spacing: 9) {
      WordRows(gap: 6, leading: 6) {
        ForEach(tokens.indices, id: \.self) { i in
          Button {
            guard tokens.indices.contains(i) else { return }
            tokens.remove(at: i)
          } label: {
            HStack(spacing: 6) {
              if !tags { Image(systemName: "person.crop.circle.fill") }
              Text((tags ? "#" : "") + tokens[i])
              Image(systemName: "xmark").font(.caption2.bold())
            }.font(.subheadline.weight(.medium)).padding(.horizontal, 12).padding(.vertical, 9)
              .foregroundStyle(tags ? PulseTheme.inverse : PulseTheme.link).background(
                tags ? PulseTheme.ink : PulseTheme.accent.opacity(0.11), in: Capsule()
              ).frame(minHeight: 44).contentShape(Rectangle())
          }.buttonStyle(TouchStyle()).accessibilityHint("Remove")
        }
      }
      HStack {
        TextField(placeholder, text: $draft).disabled(atLimit).focused($focused)
          .autocorrectionDisabled()
          .textInputAutocapitalization(.never).onSubmit {
            add(draft)
            draft = ""
          }
          .onChange(of: draft) { _, value in
            let parts = value.components(separatedBy: CharacterSet(charactersIn: ",;\n"))
            guard parts.count > 1 else { return }
            for part in parts.dropLast() { add(part) }
            draft = parts.last ?? ""
          }
        FieldIcon("plus.circle.fill", "Add") {
          add(draft)
          draft = ""
        }.disabled(draft.inputTrimmed.isEmpty || atLimit)
      }
    }.padding(.top, tokens.isEmpty ? 0 : 8).inputFrame(focused).pulseChange(tokens)
  }
  private var atLimit: Bool { limit.map { tokens.count >= max(0, $0) } ?? false }
  private func add(_ raw: String) {
    guard !atLimit else { return }
    let item =
      tags
      ? raw.inputTrimmed.trimmingCharacters(in: CharacterSet(charactersIn: "#")) : raw.inputTrimmed
    if !item.isEmpty && !tokens.contains(item) { tokens.append(item) }
  }
}

struct MentionEditor: View {
  @Binding var text: String
  let people: [String]
  let channels: [String]
  var prompt: String? = nil
  let onPick: (String) -> Void
  @FocusState private var focused: Bool
  var body: some View {
    let tail = String(text.reversed().prefix(while: { !$0.isWhitespace }).reversed())
    let options =
      tail.first == "@"
      ? people.map { "@" + $0 } : tail.first == "#" ? channels.map { "#" + $0 } : []
    let matches = options.filter { $0.lowercased().hasPrefix(tail.lowercased()) }
    VStack {
      HStack {
        Image(systemName: "at").fieldGlyph()
        TextField(
          prompt ?? (channels.isEmpty ? "Type @ to mention" : "Type @ or #"), text: $text,
          axis: .vertical
        )
        .lineLimit(1...4).textInputAutocapitalization(.never).autocorrectionDisabled().focused(
          $focused
        )
      }.inputFrame(focused)
      if focused && !matches.isEmpty {
        FieldChoices(items: matches) { token in
          text = String(text.dropLast(tail.count)) + token + " "
          onPick(token)
        }
      }
    }.pulseChange(matches)
  }
}
