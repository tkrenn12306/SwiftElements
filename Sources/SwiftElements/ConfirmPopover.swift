import SwiftUI

public struct ConfirmPopover<Trigger: View>: View {
  private let title: String
  private let actionTitle: String
  private let destructive: Bool
  private let onConfirm: () -> Void
  private let label: Trigger
  @State private var open = false
  public init(
    title: String, actionTitle: String, destructive: Bool = false, onConfirm: @escaping () -> Void,
    @ViewBuilder label: () -> Trigger
  ) {
    self.title = title
    self.actionTitle = actionTitle
    self.destructive = destructive
    self.onConfirm = onConfirm
    self.label = label()
  }
  public var body: some View {
    Button {
      open = true
    } label: {
      label
    }.buttonStyle(TouchStyle()).popover(isPresented: $open) {
      VStack(spacing: PulseTheme.Space.lg) {
        Image(systemName: destructive ? "trash" : "archivebox").elementGlyph(
          destructive ? PulseTheme.danger : PulseTheme.accent, size: 50)
        Text(title).font(PulseTheme.TypeScale.title).multilineTextAlignment(.center).fixedSize(
          horizontal: false, vertical: true)
        TrayButton(title: actionTitle, tone: destructive ? .danger : .neutral) {
          open = false
          onConfirm()
        }
        Button("Cancel") { open = false }.foregroundStyle(PulseTheme.ink).frame(minHeight: 44)
      }.padding(PulseTheme.Space.xl).frame(idealWidth: 275, maxWidth: 340)
        .presentationCompactAdaptation(.popover)
    }
  }
}
