import SwiftUI

public struct ProgressCard: View {
  private let title: String
  private let progress: Double
  private let detail: String
  public init(title: String, progress: Double, detail: String) {
    self.title = title
    self.progress = progress
    self.detail = detail
  }
  public var body: some View {
    let fraction = min(1, max(0, progress))
    Card {
      HStack(spacing: PulseTheme.Space.xl) {
        PulseRing(value: fraction)
        VStack(alignment: .leading, spacing: 6) {
          Text(title).font(PulseTheme.TypeScale.title)
          Text(detail).font(PulseTheme.TypeScale.detail).foregroundStyle(PulseTheme.muted)
        }
      }
    }.accessibilityElement(children: .combine)
  }
}
