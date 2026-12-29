import SwiftUI

/// Optional example content. The controls work without the gallery's image asset.
public enum JournalArtwork {
  public static let places = [
    "Faroe Islands", "Mount Fuji", "Amalfi Coast", "Lisbon", "Lofoten", "Monument Valley",
  ]
  public static let regions = ["North Atlantic", "Japan", "Italy", "Portugal", "Norway", "Arizona"]
  @MainActor public static func photo(_ index: Int) -> some View {
    MediaArtwork(index, atlas: "JournalAtlas.jpg")
  }
  @MainActor public static func cover(
    _ index: Int, caption: String? = nil, title: String? = nil, height: CGFloat = 230,
    bottom: CGFloat = 20
  ) -> some View {
    let i = abs(index % 6)
    return photo(i).overlay(
      LinearGradient(
        colors: [.clear, .black.opacity(0.1), .black.opacity(0.84)], startPoint: .top,
        endPoint: .bottom)
    )
    .overlay(alignment: .bottomLeading) {
      VStack(alignment: .leading, spacing: 6) {
        Text((caption ?? regions[i]).uppercased()).font(.system(size: 10, weight: .bold)).tracking(
          1.6)
        Text(title ?? places[i]).font(.system(size: 28, weight: .bold)).tracking(-0.9)
          .minimumScaleFactor(0.65).lineLimit(1)
      }.foregroundStyle(.white).padding(.horizontal, 20).padding(.bottom, bottom)
    }.frame(height: height).clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
  }
  @MainActor public static func rows(start: Int = 0, count: Int = 6) -> some View {
    VStack(spacing: 8) {
      ForEach(0..<max(0, count), id: \.self) { n in
        let i = abs((n + start) % 6)
        HStack {
          ElementRow(places[i], detail: regions[i]) { photo(i) }
          Text(["12", "08", "16", "06", "09", "24"][i]).font(.caption.monospacedDigit())
            .foregroundStyle(PulseTheme.muted)
        }
      }
    }
  }
}
