import SwiftUI

public struct DateStrip: View {
  @Binding private var date: Date
  @State private var anchor: Date
  public init(date: Binding<Date>) {
    self._date = date
    self._anchor = State(initialValue: date.wrappedValue)
  }
  public var body: some View {
    let calendar = Calendar.current
    let start = calendar.dateInterval(of: .weekOfYear, for: anchor)?.start ?? anchor
    VStack(alignment: .leading, spacing: 14) {
      HStack {
        Text(date.formatted(.dateTime.month(.wide).year())).font(.headline).contentTransition(
          .numericText())
        Spacer()
        Button("Today") { date = Date() }.font(.subheadline.weight(.semibold)).foregroundStyle(
          PulseTheme.link
        ).frame(minHeight: 44)
      }.padding(.horizontal, 6)
      ScrollViewReader { reader in
        ScrollView(.horizontal) {
          HStack(spacing: 0) {
            ForEach(-4...4, id: \.self) { week in
              HStack(spacing: 0) {
                ForEach(0..<7, id: \.self) { i in
                  let day = calendar.date(byAdding: .day, value: week * 7 + i, to: start) ?? start
                  let on = calendar.isDate(day, inSameDayAs: date)
                  Button {
                    date = day
                  } label: {
                    VStack(spacing: PulseTheme.Space.sm) {
                      Text(day.formatted(.dateTime.weekday(.narrow))).font(
                        PulseTheme.TypeScale.caption)
                      Text(day.formatted(.dateTime.day())).font(PulseTheme.TypeScale.action)
                      Circle().fill(
                        calendar.isDateInToday(day)
                          ? (on ? PulseTheme.inverse : PulseTheme.accent) : .clear
                      ).frame(width: 4, height: 4)
                    }
                    .frame(maxWidth: .infinity, minHeight: 72).foregroundStyle(
                      on ? PulseTheme.inverse : PulseTheme.ink
                    )
                    .background(on ? PulseTheme.ink : .clear, in: Capsule())
                  }.buttonStyle(TouchStyle()).accessibilityLabel(
                    day.formatted(date: .complete, time: .omitted)
                  ).accessibilityAddTraits(on ? .isSelected : [])
                }
              }.containerRelativeFrame(.horizontal).id(week)
            }
          }.scrollTargetLayout().pulseChange(date)
        }.scrollTargetBehavior(.paging).scrollIndicators(.hidden)
          .onChange(of: date, initial: true) {
            let day = calendar.startOfDay(for: date)
            let delta = calendar.dateComponents([.day], from: start, to: day).day ?? 0
            if (-28...34).contains(delta) {
              reader.scrollTo(Int(floor(Double(delta) / 7)), anchor: .center)
            } else {
              anchor = date
              reader.scrollTo(0, anchor: .center)
            }
          }
      }
    }.padding(12).fieldPanel().sensoryFeedback(.selection, trigger: date)
  }
}
