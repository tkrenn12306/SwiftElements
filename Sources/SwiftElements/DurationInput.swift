import SwiftUI

public struct DurationInput: View {
  @Binding private var seconds: Int

  public init(seconds: Binding<Int>) {
    self._seconds = seconds
  }
  public var body: some View {
    HStack(spacing: 0) {
      wheel("Hours", 3600, 100)
      wheel("Min", 60, 60)
      wheel("Sec", 1, 60)
    }.inputFrame()
  }
  private func wheel(_ title: String, _ factor: Int, _ count: Int) -> some View {
    VStack {
      Text(title).font(PulseTheme.TypeScale.caption).foregroundStyle(PulseTheme.muted)
      Picker(
        title,
        selection: Binding(
          get: { max(0, seconds) / factor % count },
          set: { next in
            let total = max(0, seconds)
            seconds = total + (next - total / factor % count) * factor
          })
      ) {
        ForEach(0..<count, id: \.self) { i in
          Text(String(format: "%02d", i)).monospacedDigit().tag(i)
        }
      }.pickerStyle(.wheel).frame(maxWidth: .infinity).frame(height: 104).clipped()
    }
  }
}
