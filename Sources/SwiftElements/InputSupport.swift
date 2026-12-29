import SwiftUI

struct FieldChrome: ViewModifier {
  @Environment(\.pulseSize) var size
  @Environment(\.colorSchemeContrast) var contrast
  @ScaledMetric(relativeTo: .body) var scale: CGFloat = 1
  let focused: Bool
  let invalid: Bool
  @Environment(\.pulseReducedMotion) var reduced
  @Environment(\.isEnabled) var enabled
  func body(content: Content) -> some View {
    let tone = invalid ? PulseTheme.danger : PulseTheme.accent
    content.font(.system(size: size.pointSize * scale)).padding(.horizontal, size.inset - 3)
      .padding(.vertical, PulseTheme.Space.xs)
      .frame(maxWidth: .infinity, minHeight: size.height + 8, alignment: .leading)
      .background(PulseTheme.panel, in: size.shape)
      .overlay(
        size.shape.strokeBorder(
          focused || invalid ? tone : PulseTheme.border,
          lineWidth: contrast == .increased ? 2 : focused ? 1.5 : 1
        ).allowsHitTesting(false)
      )
      .background(size.shape.fill(tone.opacity(focused || invalid ? 0.1 : 0)).padding(-3))
      .shadow(color: .black.opacity(0.055), radius: 4, y: 2)
      .frame(minHeight: PulseTheme.target).contentShape(Rectangle()).opacity(enabled ? 1 : 0.48)
      .pulseChange(focused).pulseChange(invalid)
      .tint(PulseTheme.accent)
  }
}

extension View {
  func fieldPanel() -> some View {
    background(PulseTheme.panel, in: .rect(cornerRadius: 22))
      .overlay(
        RoundedRectangle(cornerRadius: 22, style: .continuous).strokeBorder(PulseTheme.border)
          .allowsHitTesting(false)
      )
      .shadow(color: .black.opacity(0.055), radius: 10, y: 5)
  }
  func fieldGlyph() -> some View {
    font(.subheadline.weight(.semibold)).foregroundStyle(PulseTheme.link).frame(
      width: 32, height: 32
    )
    .background(PulseTheme.accent.opacity(0.11), in: Circle()).accessibilityHidden(true)
  }
  func inputFrame(_ active: Bool = false, invalid: Bool = false) -> some View {
    modifier(FieldChrome(focused: active, invalid: invalid))
  }
  func inputPill(_ active: Bool = true) -> some View {
    modifier(PulseFrame()).foregroundStyle(active ? PulseTheme.inverse : PulseTheme.ink)
      .background(active ? PulseTheme.ink : PulseTheme.panel, in: Capsule())
      .overlay(Capsule().strokeBorder(active ? .clear : PulseTheme.border))
      .frame(minHeight: PulseTheme.target).contentShape(Rectangle())
  }
}
struct FieldIcon: View {
  let icon: String
  let label: String
  let action: () -> Void
  init(_ icon: String, _ label: String, action: @escaping () -> Void) {
    self.icon = icon
    self.label = label
    self.action = action
  }
  var body: some View {
    Button(action: action) {
      Image(systemName: icon).font(.body.weight(.medium)).frame(
        width: PulseTheme.target, height: PulseTheme.target
      ).background {
        if ["minus", "plus", "trash", "checkmark", "arrow.uturn.backward"].contains(icon) {
          Circle().fill(icon == "checkmark" ? PulseTheme.accent.opacity(0.12) : PulseTheme.raised)
            .padding(4)
        }
      }.contentShape(Rectangle()).contentTransition(.symbolEffect(.replace))
    }
    .buttonStyle(TouchStyle()).foregroundStyle(
      icon == "trash"
        ? PulseTheme.errorText : icon == "checkmark" ? PulseTheme.link : PulseTheme.ink
    ).accessibilityLabel(label)
  }
}
struct FieldChoices: View {
  let items: [String]
  let choose: (String) -> Void
  var body: some View {
    VStack(spacing: 0) {
      ForEach(Array(items.prefix(6)), id: \.self) { item in
        Button {
          choose(item)
        } label: {
          HStack {
            Image(
              systemName: item.hasPrefix("@")
                ? "person.fill"
                : item.contains("@")
                  ? "envelope" : item.hasPrefix("#") ? "number" : "magnifyingglass"
            ).fieldGlyph()
            Text(item).font(.subheadline.weight(.medium)).multilineTextAlignment(.leading)
              .lineLimit(2)
            Spacer()
            Image(systemName: "arrow.up.left").font(PulseTheme.TypeScale.caption).foregroundStyle(
              PulseTheme.muted)
          }
          .frame(minHeight: PulseTheme.target).contentShape(Rectangle())
        }.buttonStyle(TouchStyle())
      }
    }.padding(PulseTheme.Space.md).fieldPanel().transition(
      .opacity.combined(with: .scale(scale: 0.98, anchor: .top)))
  }
}

extension String {
  var inputTrimmed: String { trimmingCharacters(in: .whitespacesAndNewlines) }
  var inputDigits: String { String(filter { $0.isASCII && $0.isNumber }) }
}
