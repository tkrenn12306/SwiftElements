import SwiftUI

public struct Snapshot<Content: View>: View {
  private let content: Content
  private let onCapture: (UIImage) -> Void
  @Environment(\.displayScale) private var scale
  @Environment(\.colorScheme) private var scheme
  @Environment(\.pulseReducedMotion) private var reduced
  @State private var size = CGSize.zero
  @State private var capture: UIImage?
  @State private var flash = false
  @State private var share = false
  @State private var failed = false
  public init(
    @ViewBuilder content: () -> Content, onCapture: @escaping (UIImage) -> Void = { _ in }
  ) {
    self.content = content()
    self.onCapture = onCapture
  }
  public var body: some View {
    VStack(spacing: 16) {
      content.onGeometryChange(for: CGSize.self) {
        $0.size
      } action: {
        size = $0
      }
      .overlay(Color.white.opacity(flash ? 0.8 : 0).allowsHitTesting(false))
      .overlay(alignment: .bottomTrailing) {
        if let capture {
          Image(uiImage: capture).resizable().scaledToFit().frame(width: 96)
            .padding(5).background(.white, in: RoundedRectangle(cornerRadius: 6))
            .rotationEffect(.degrees(reduced ? 0 : 7)).shadow(radius: 8, y: 4).padding(16)
            .transition(
              reduced
                ? .opacity : .scale(scale: 0.35, anchor: .bottomTrailing).combined(with: .opacity)
            )
            .accessibilityHidden(true)
        }
      }
      if capture != nil {
        HStack(spacing: 12) {
          Button {
            capture = nil
          } label: {
            Image(systemName: "xmark").tileIcon(44).background(PulseTheme.raised, in: Circle())
          }.accessibilityLabel("Discard snapshot")
          Button {
            share = true
          } label: {
            Label("Share image", systemImage: "square.and.arrow.up").mediaAction()
          }
        }
      } else {
        Button(action: render) { Label("Take snapshot", systemImage: "camera.fill").mediaAction() }
          .disabled(size.width <= 0 || size.height <= 0)
      }
      if failed {
        Text("Unable to capture this view.").font(.caption).foregroundStyle(PulseTheme.errorText)
      }
    }.buttonStyle(TouchStyle()).pulseChange(capture != nil)
      .sheet(isPresented: $share) {
        if let capture { SnapshotShare(image: capture).presentationDetents([.medium, .large]) }
      }
      .task(id: flash) { if flash { withAnimation(.easeOut(duration: 0.22)) { flash = false } } }
  }
  private func render() {
    let renderer = ImageRenderer(
      content: content.frame(width: size.width, height: size.height).environment(
        \.colorScheme, scheme))
    renderer.scale = scale
    guard let image = renderer.uiImage else {
      failed = true
      return
    }
    failed = false
    flash = !reduced
    capture = image
    onCapture(image)
  }
}
private struct SnapshotShare: UIViewControllerRepresentable {
  let image: UIImage
  func makeUIViewController(context: Context) -> UIActivityViewController {
    UIActivityViewController(activityItems: [image], applicationActivities: nil)
  }
  func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
