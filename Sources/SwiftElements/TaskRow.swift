import SwiftUI

public struct TaskRow: View {
  private let title: String
  private let detail: String
  @Environment(\.pulseReducedMotion) private var reduced
  @Binding private var done: Bool

  public init(title: String, done: Binding<Bool>, detail: String = "") {
    self.detail = detail
    self.title = title
    self._done = done
  }
  public var body: some View {
    Button {
      done.toggle()
    } label: {
      HStack(spacing: PulseTheme.Space.md) {
        Image(systemName: done ? "checkmark.circle.fill" : "circle").font(.title2).foregroundStyle(
          done ? PulseTheme.success : PulseTheme.muted
        ).symbolEffect(.bounce, value: reduced ? false : done)
        VStack(alignment: .leading, spacing: 4) {
          Text(title).font(PulseTheme.TypeScale.action).strikethrough(done).foregroundStyle(
            done ? PulseTheme.muted : PulseTheme.ink)
          if !detail.isEmpty { Text(detail).font(.caption).foregroundStyle(PulseTheme.muted) }
        }
        Spacer()
      }.elementPanel(16, radius: 18)
    }.buttonStyle(TouchStyle()).pulseChange(done).sensoryFeedback(.success, trigger: done) {
      !$0 && $1
    }.accessibilityValue(done ? "Done" : "Open")
  }
}
