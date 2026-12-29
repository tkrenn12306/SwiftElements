import SwiftUI

/// The gallery supplies a 3 × 2 photo sheet. Standalone previews also work without that asset.
public struct MediaArtwork: View {
  private let tile: Int
  private let atlas: String
  public init(_ index: Int) { self.init(index, atlas: "ElementsAtlas.jpg") }
  init(_ index: Int, atlas: String) {
    tile = abs(index % 6)
    self.atlas = atlas
  }
  public var body: some View {
    GeometryReader { geo in
      if let image = UIImage(named: atlas) {
        let side = max(geo.size.width, geo.size.height) * 1.018
        Image(uiImage: image).resizable().frame(width: 3 * side, height: 2 * side)
          .offset(
            x: (geo.size.width - side) / 2 - CGFloat(tile % 3) * side,
            y: (geo.size.height - side) / 2 - CGFloat(tile / 3) * side)
      } else {
        CardArtwork.landscape(tile)
      }
    }.clipped().accessibilityHidden(true)
  }
}
