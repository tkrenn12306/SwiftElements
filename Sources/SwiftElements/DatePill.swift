import SwiftUI

public struct DatePill: View {
  @Binding private var date: Date
  @State private var open = false
  public init(date: Binding<Date>) {
    self._date = date
  }
  public var body: some View {
    VStack {
      Button {
        open.toggle()
      } label: {
        HStack {
          Label(date.formatted(date: .abbreviated, time: .omitted), systemImage: "calendar")
          Image(systemName: "chevron.down").font(.caption.bold()).rotationEffect(
            .degrees(open ? 180 : 0))
        }
        .inputPill()
      }.buttonStyle(TouchStyle())
      if open {
        DatePicker("Date", selection: $date, displayedComponents: .date).datePickerStyle(.graphical)
          .tint(PulseTheme.accent).padding(6).fieldPanel()
          .transition(.opacity.combined(with: .scale(scale: 0.94, anchor: .top)))
      }
    }.pulseChange(open)
  }
}
