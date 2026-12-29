import SwiftUI

struct TrayButton: View {
  let title: String
  var tone: PulseTone = .neutral
  let action: () -> Void
  var body: some View {
    Button(role: tone == .danger ? .destructive : nil, action: action) { Text(title) }.buttonStyle(
      PulseButtonStyle(tone: tone))
  }
}
struct TrayHeader: View {
  let title: String
  @Environment(\.dismiss) private var dismiss
  var body: some View {
    HStack {
      Text(title).font(PulseTheme.TypeScale.heading).tracking(-0.55)
      Spacer()
      Button {
        dismiss()
      } label: {
        Image(systemName: "xmark").font(PulseTheme.TypeScale.action).frame(
          width: PulseTheme.target, height: PulseTheme.target
        )
        .background(PulseTheme.raised, in: Circle())
      }.buttonStyle(TouchStyle()).accessibilityLabel("Close")
    }
  }
}
struct DecisionTray: View {
  let title: String
  let message: String
  let icon: String
  let actionTitle: String
  var cancelTitle: String? = "Cancel"
  var tone: PulseTone = .neutral
  var actionTone: PulseTone? = nil
  var accent: Color? = nil
  let action: () -> Void
  @Environment(\.dismiss) private var dismiss
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var entered = false
  var body: some View {
    let color = accent ?? tone.fill
    DynamicHeightSheet {
      VStack(spacing: 18) {
        Image(systemName: icon).font(.system(size: 30, weight: .semibold)).foregroundStyle(color)
          .frame(width: 74, height: 74)
          .background(color.opacity(0.1), in: RoundedRectangle(cornerRadius: 25)).overlay(
            RoundedRectangle(cornerRadius: 25).strokeBorder(color.opacity(0.13))
          )
          .scaleEffect(entered || reduced ? 1 : 0.6).symbolEffect(
            .bounce, value: entered && !reduced
          ).accessibilityHidden(true)
        VStack(spacing: PulseTheme.Space.sm) {
          Text(title).font(PulseTheme.TypeScale.heading).tracking(-0.55)
          Text(message).font(PulseTheme.TypeScale.detail).foregroundStyle(PulseTheme.muted)
            .lineSpacing(3)
        }.multilineTextAlignment(.center).fixedSize(horizontal: false, vertical: true)
        VStack(spacing: 8) {
          TrayButton(title: actionTitle, tone: actionTone ?? tone) {
            dismiss()
            action()
          }
          if let cancelTitle {
            Button {
              dismiss()
            } label: {
              Text(cancelTitle).font(PulseTheme.TypeScale.action).frame(
                maxWidth: .infinity, minHeight: 46
              ).background(PulseTheme.raised, in: RoundedRectangle(cornerRadius: 16))
            }.buttonStyle(TouchStyle())
          }
        }
      }.padding(PulseTheme.Space.xxl).padding(.top, 10).onAppear {
        withAnimation(reduced ? nil : PulseTheme.Motion.rebound) { entered = true }
      }
    }
  }
}
