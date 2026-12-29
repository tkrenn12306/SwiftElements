import SwiftUI

public struct SourceStack: View {
  private let sources: [PulseSource]
  @State private var open: Bool
  public init(sources: [PulseSource], expanded: Bool = false) {
    var seen = Set<String>()
    self.sources = sources.filter { item in
      guard let url = URL(string: item.link), let host = url.host, !host.isEmpty,
        ["http", "https"].contains(url.scheme?.lowercased() ?? "")
      else { return false }
      return seen.insert(item.link).inserted
    }
    _open = State(initialValue: expanded)
  }
  private func mark(_ i: Int) -> some View {
    let source = sources[i]
    let host = URL(string: source.link)?.host?.replacingOccurrences(of: "www.", with: "") ?? ""
    return Text(host.prefix(1).uppercased()).font(
      .system(size: 12, weight: .bold, design: .rounded)
    )
    .foregroundStyle(.white).frame(width: 24, height: 24)
    .background(
      [PulseTheme.accent, Color.orange, Color.purple, Color.teal][i % 4].gradient, in: Circle()
    )
    .overlay(Circle().strokeBorder(PulseTheme.panel, lineWidth: 2)).accessibilityHidden(true)
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      Button {
        open.toggle()
      } label: {
        HStack(spacing: 8) {
          HStack(spacing: -6) {
            ForEach(0..<min(4, sources.count), id: \.self) { i in mark(i) }
          }
          Text(sources.count == 1 ? "1 source" : "\(sources.count) sources").font(
            .footnote.weight(.medium))
          Image(systemName: "chevron.down").rotationEffect(.degrees(open ? 180 : 0)).font(
            .caption2.weight(.semibold))
        }.foregroundStyle(PulseTheme.muted).frame(minHeight: 44).contentShape(Rectangle())
      }.buttonStyle(TouchStyle()).disabled(sources.isEmpty).accessibilityValue(
        open ? "Expanded" : "Collapsed")
      if open {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 8)], spacing: 8) {
          ForEach(sources.indices, id: \.self) { i in
            let item = sources[i]
            if let url = URL(string: item.link) {
              Link(destination: url) {
                HStack(spacing: 9) {
                  mark(i)
                  VStack(alignment: .leading, spacing: 3) {
                    Text(url.host ?? "").font(.caption).foregroundStyle(PulseTheme.muted).lineLimit(
                      1)
                    Text(item.title).font(.footnote.weight(.medium)).lineLimit(2).foregroundStyle(
                      PulseTheme.ink)
                  }
                  Spacer(minLength: 0)
                  Text("\(i+1)").font(.caption2.monospacedDigit()).frame(width: 21, height: 21)
                    .foregroundStyle(PulseTheme.muted).background(
                      PulseTheme.ink.opacity(0.055), in: Circle())
                }.padding(10).overlay(
                  RoundedRectangle(cornerRadius: 14).strokeBorder(PulseTheme.border))
              }.buttonStyle(TouchStyle())
            }
          }
        }.transition(.opacity.combined(with: .move(edge: .top)))
      }
    }.pulseChange(open)
  }
}
public struct PulseSource: Identifiable, Hashable, Sendable {
  public var id: String { link }
  public let title: String
  public let link: String
  public init(_ title: String, _ link: String) {
    self.title = title
    self.link = link
  }
}
