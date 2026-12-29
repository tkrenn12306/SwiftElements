import SwiftUI

public struct SkeletonList: View {
  private let count: Int
  public init(count: Int = 3) {
    self.count = count
  }
  public var body: some View {
    VStack(spacing: 18) {
      ForEach(0..<max(0, count), id: \.self) { i in
        HStack(spacing: 14) {
          RoundedRectangle(cornerRadius: 13).frame(
            width: PulseTheme.target, height: PulseTheme.target)
          VStack(alignment: .leading, spacing: 9) {
            Capsule().frame(maxWidth: i % 2 == 0 ? 140 : 100).frame(height: 12)
            Capsule().frame(height: 9).opacity(0.7)
          }
          Spacer(minLength: 12)
          Capsule().frame(width: 36, height: 10)
        }
      }
    }.pulseSkeleton()
  }
}
