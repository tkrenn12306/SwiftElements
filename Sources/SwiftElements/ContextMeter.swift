import SwiftUI

/// The limit includes the output reserve. Any unclassified input appears as "Other".
public struct ContextMeter: View {
  private let used: Int
  private let limit: Int
  private let reserved: Int
  private let breakdown: [(String, Int)]
  @State private var focused: Int?

  public init(used: Int, limit: Int, breakdown: [(String, Int)] = [], reserved: Int = 0) {
    self.used = max(0, used)
    self.limit = max(1, limit)
    self.reserved = max(0, reserved)
    self.breakdown = breakdown
  }
  private struct Entry {
    var name: String
    var value: Int
    var color: Color
    var outlined = false
  }
  private var entries: [Entry] {
    var remaining = used
    var list = [Entry]()
    let colors = [
      Color(red: 0.72, green: 0.1, blue: 0.5), Color(red: 0.64, green: 0.69, blue: 0),
      Color(red: 0, green: 0.57, blue: 0.75), Color(red: 0.47, green: 0.3, blue: 1),
    ]
    for (i, pair) in breakdown.enumerated() {
      let amount = min(remaining, max(0, pair.1))
      remaining -= amount
      list.append(Entry(name: pair.0, value: amount, color: colors[i % colors.count]))
    }
    if remaining > 0 || list.isEmpty {
      list.append(
        Entry(name: list.isEmpty ? "Used" : "Other", value: remaining, color: PulseTheme.accent))
    }
    let reserve = min(reserved, max(0, limit - used))
    list.append(
      Entry(
        name: "Free", value: max(0, limit - used - reserve), color: PulseTheme.ink.opacity(0.065)))
    if reserved > 0 {
      list.append(
        Entry(name: "Output reserve", value: reserve, color: PulseTheme.muted, outlined: true))
    }
    return list
  }
  private func short(_ n: Int) -> String {
    n.formatted(
      .number.notation(.compactName).precision(.fractionLength(0...1)).locale(
        Locale(identifier: "en_US")))
  }
  private func share(_ n: Int) -> String {
    (Double(n) / Double(limit)).formatted(.percent.precision(.fractionLength(0...1)))
  }
  @ViewBuilder private func matrix(_ rows: [Entry]) -> some View {
    let ends = rows.reduce(into: [Int]()) { counts, row in
      counts.append(min(limit, (counts.last ?? 0) + row.value))
    }
    VStack(spacing: 3) {
      ForEach(0..<10, id: \.self) { row in
        HStack(spacing: 3) {
          ForEach(0..<20, id: \.self) { column in
            let point = (Double(row * 20 + column) + 0.5) / 200
            let i = ends.firstIndex { Double($0) / Double(limit) > point } ?? (rows.count - 1)
            let entry = rows[i]
            RoundedRectangle(cornerRadius: 2.5).fill(entry.outlined ? .clear : entry.color)
              .overlay {
                if entry.outlined {
                  RoundedRectangle(cornerRadius: 2.5).strokeBorder(PulseTheme.muted.opacity(0.45))
                }
              }
              .aspectRatio(1, contentMode: .fit).opacity(focused == nil || focused == i ? 1 : 0.18)
          }
        }
      }
    }.accessibilityHidden(true)
  }
  public var body: some View {
    let rows = entries
    VStack(alignment: .leading, spacing: 12) {
      HStack(alignment: .firstTextBaseline, spacing: 6) {
        Text(short(used)).font(.system(.title, weight: .medium)).tracking(-1).contentTransition(
          .numericText())
        Text("of \(short(limit)) tokens").font(.caption).foregroundStyle(.secondary)
        Spacer(minLength: 0)
        Text((Double(used) / Double(limit)).formatted(.percent.precision(.fractionLength(0))))
          .monospacedDigit()
          .font(.footnote.weight(.semibold)).foregroundStyle(
            used > limit - min(reserved, limit) ? PulseTheme.errorText : PulseTheme.link)
      }.lineLimit(1).minimumScaleFactor(0.72)
      matrix(rows)
      if used > limit - min(reserved, limit) {
        Text("Context limit reached").foregroundStyle(PulseTheme.errorText).font(.caption)
      }
      VStack(spacing: 0) {
        ForEach(rows.indices, id: \.self) { i in
          let entry = rows[i]
          Button {
            focused = focused == i ? nil : i
          } label: {
            HStack(spacing: 8) {
              RoundedRectangle(cornerRadius: 3).fill(entry.outlined ? .clear : entry.color)
                .frame(width: 10, height: 10).overlay {
                  if entry.outlined { RoundedRectangle(cornerRadius: 3).stroke(PulseTheme.border) }
                }
              Text(entry.name).lineLimit(1).minimumScaleFactor(0.8)
              Spacer(minLength: 0)
              Text(short(entry.value)).monospacedDigit()
              Text(share(entry.value)).monospacedDigit().foregroundStyle(.secondary).frame(
                minWidth: 52, alignment: .trailing)
            }.font(.footnote).padding(.horizontal, 6).frame(minHeight: 34)
              .background(
                focused == i ? PulseTheme.ink.opacity(0.05) : .clear, in: .rect(cornerRadius: 9)
              ).contentShape(Rectangle())
          }.buttonStyle(TouchStyle()).accessibilityAddTraits(focused == i ? .isSelected : [])
        }
      }
    }.pulseChange(focused).pulseChange(used).onChange(of: rows.map(\.name)) { focused = nil }
  }
}
