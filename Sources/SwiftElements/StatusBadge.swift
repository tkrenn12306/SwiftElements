import SwiftUI

public struct StatusBadge: View {
  private let status: PulseStatus
  private let title: String

  public init(status: PulseStatus, title: String) {
    self.status = status
    self.title = title
  }
  public var body: some View {

    HStack(spacing: 8) {
      if status == .busy {
        ProgressView().controlSize(.mini).tint(status.tint)
      } else {
        Circle().fill(status.tint).frame(width: 8, height: 8).background(
          Circle().fill(status.tint.opacity(0.14)).padding(-3))
      }
      Text(title).font(.footnote.weight(.semibold)).contentTransition(.interpolate)
    }.foregroundStyle(
      status == .failure
        ? PulseTheme.errorText
        : status == .success
          ? PulseTheme.successText : status == .info ? PulseTheme.link : PulseTheme.ink
    )
    .padding(.horizontal, 14).frame(minHeight: 34).background(
      status.tint.opacity(0.09), in: Capsule()
    )
    .overlay(Capsule().strokeBorder(status.tint.opacity(0.16))).pulseChange(status)
    .accessibilityElement(children: .combine)
  }
}
