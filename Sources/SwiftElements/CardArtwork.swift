import SwiftUI

/// Optional, asset-free illustrations used in the gallery and previews.
@MainActor public enum CardArtwork {
  public static func poster(
    _ title: String, caption: String, variant: Int = 0, height: CGFloat = 202
  ) -> some View {
    ZStack(alignment: .bottomLeading) {
      landscape(variant)
      LinearGradient(
        colors: [.clear, .black.opacity(0.66)], startPoint: .center, endPoint: .bottom)
      VStack(alignment: .leading, spacing: 6) {
        Text(caption.uppercased()).cardTag()
        Text(title).font(.system(.largeTitle, design: .serif, weight: .semibold)).tracking(-1)
      }.foregroundStyle(.white).padding(PulseTheme.cardPadding)
    }.frame(maxWidth: .infinity).frame(height: height).clipShape(PulseTheme.cardShape)
  }

  public static func landscape(_ variant: Int = 0) -> some View {
    let palettes: [[Color]] = [
      [PulseTheme.midnight, PulseTheme.accent, Color(red: 0.94, green: 0.82, blue: 0.72)],
      [Color(red: 0.35, green: 0.1, blue: 0.25), .orange, Color(red: 1, green: 0.87, blue: 0.68)],
      [
        Color(red: 0.01, green: 0.16, blue: 0.19), .teal, Color(red: 0.73, green: 0.94, blue: 0.79),
      ],
    ]
    let v = abs(variant % 3)
    let colors = palettes[v]
    return Canvas { ctx, size in
      let w = size.width
      let h = size.height
      ctx.fill(
        Path(CGRect(origin: .zero, size: size)),
        with: .linearGradient(
          Gradient(colors: colors), startPoint: .zero, endPoint: CGPoint(x: w * 0.15, y: h * 0.82)))
      var stars = Path()
      for i in 1...62 {
        let x = w * abs(sin(Double(i) * 17.29))
        let y = h * 0.41 * abs(cos(Double(i) * 4.76))
        let r = CGFloat(i % 4 + 1) * 0.37
        stars.addEllipse(in: CGRect(x: x, y: y, width: r, height: r))
      }
      ctx.fill(stars, with: .color(.white.opacity(0.46)))
      let radius = min(w, h) * 0.17
      let center = CGPoint(x: w * (v == 1 ? 0.32 : 0.7), y: h * 0.34)
      ctx.fill(
        Path(
          ellipseIn: CGRect(
            x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2)),
        with: .linearGradient(
          Gradient(colors: [.white, colors[2]]), startPoint: CGPoint(x: 0, y: center.y - radius),
          endPoint: CGPoint(x: 0, y: center.y + radius)))
      for layer in 0..<6 {
        let k = CGFloat(layer)
        var path = Path()
        path.move(to: .init(x: 0, y: h))
        for j in 0...180 {
          let u = Double(j) / 180
          let a = u * 7 + Double(layer) * 2.5 + Double(v) * 1.8
          let ridge =
            0.11 * sin(a) + 0.04 * cos(3.1 * a) + 0.012 * sin(12 * a) + 0.006 * cos(43 * a)
          path.addLine(to: .init(x: w * u, y: h * (0.45 + 0.082 * k + ridge)))
        }
        path.addLine(to: .init(x: w, y: h))
        path.closeSubpath()
        ctx.fill(path, with: .color(colors[0].opacity(0.25 + 0.13 * k)))
        ctx.stroke(path, with: .color(.white.opacity(0.13)), lineWidth: 0.6)
      }
    }.accessibilityHidden(true)
  }

  public static func foil(_ title: String, number: String, color: Color = PulseTheme.midnight)
    -> some View
  {
    VStack(alignment: .leading) {
      HStack {
        Image(systemName: "swift").font(.title2).frame(width: 36, height: 36).background(
          .white.opacity(0.16), in: Circle())
        Text(title).font(.title3.bold()).tracking(-0.6).lineLimit(1).minimumScaleFactor(0.65)
        Spacer()
        Image(systemName: "wave.3.right").font(PulseTheme.TypeScale.title)
      }
      Spacer()
      Text(number).font(.system(.title2, design: .rounded, weight: .semibold)).tracking(0.5)
        .minimumScaleFactor(0.6).lineLimit(1)
      Text("SWIFT ELEMENTS    /    MEMBER").cardTag().opacity(0.75)
    }.padding(21).foregroundStyle(.white).frame(height: 196)
      .background {
        LinearGradient(
          colors: [color, color.opacity(0.6), .black.opacity(0.94)], startPoint: .topLeading,
          endPoint: .bottomTrailing
        ).background(Color.black)
        RadialGradient(
          colors: [color.opacity(0.92), .clear], center: .trailing, startRadius: 5, endRadius: 215)
        Canvas { context, size in
          for i in 0..<46 {
            let t = CGFloat(i)
            let rect = CGRect(
              x: size.width * 0.46 - t * 1.7, y: -size.height * 0.6 + t * 3.8,
              width: size.width * 0.77 + t * 2, height: size.height * 1.31)
            context.stroke(
              Path(ellipseIn: rect),
              with: .color(.white.opacity(0.14 + 0.25 * pow(sin(Double(t) / 11), 2))),
              lineWidth: 0.8)
          }
        }
      }.clipShape(PulseTheme.cardShape)
      .overlay(PulseTheme.cardShape.strokeBorder(.white.opacity(0.2)))
  }
}
