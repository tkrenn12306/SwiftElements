import SwiftUI

public struct PulseActionSheet: View {
  private let title: String
  private let actions: [ButtonOption]
  private let destructiveLast: Bool
  @Environment(\.dismiss) private var dismiss
  public init(title: String, actions: [ButtonOption], destructiveLast: Bool = false) {
    self.title = title
    self.actions = actions
    self.destructiveLast = destructiveLast
  }
  public var body: some View {

    DynamicHeightSheet {
      VStack(spacing: 8) {
        TrayHeader(title: title).padding(.bottom, 6)
        ForEach(actions.indices, id: \.self) { i in
          let item = actions[i]
          let danger = (destructiveLast && i == actions.count - 1) || item.role == .destructive
          Button {
            dismiss()
            item.action()
          } label: {
            HStack(spacing: 12) {
              Image(systemName: item.icon).frame(width: 24)
              Text(item.title).font(PulseTheme.TypeScale.action)
              Spacer()
              Image(systemName: "chevron.right").font(.caption).opacity(0.45)
            }.padding(.horizontal, 16).frame(minHeight: 54)
              .foregroundStyle(danger ? PulseTheme.errorText : PulseTheme.ink)
              .background(
                danger ? PulseTheme.danger.opacity(0.08) : PulseTheme.canvas,
                in: RoundedRectangle(cornerRadius: 16))
          }.buttonStyle(TouchStyle())
        }
      }.padding(22)
    }
  }
}
