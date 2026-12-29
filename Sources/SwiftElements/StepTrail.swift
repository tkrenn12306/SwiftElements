import SwiftUI

public struct StepTrail: View {
  private let titles: [String]
  @Binding private var selection: Int
  private let through: Int?
  @Environment(\.pulseReducedMotion) private var reduced
  @Environment(\.isEnabled) private var enabled
  @Namespace private var track
  @State private var frames = [Int: CGRect]()
  @State private var rejected = 0
  @State private var blocked: Int?
  @GestureState private var preview: Int?
  /// Pass the highest completed or available step to prevent skipping required input.
  public init(titles: [String], selection: Binding<Int>, through: Int? = nil) {
    self.titles = titles
    _selection = selection
    self.through = through
  }
  private var limit: Int { max(0, min(titles.count - 1, through ?? titles.count - 1)) }
  private var active: Int { max(0, min(selection, limit)) }
  private func choose(_ i: Int) {
    if i <= limit {
      selection = i
    } else {
      blocked = i
      rejected += 1
    }
  }
  private func stop(_ x: CGFloat) -> Int {
    titles.indices.min { abs((frames[$0]?.midX ?? 0) - x) < abs((frames[$1]?.midX ?? 0) - x) }
      ?? active
  }
  private func step(_ i: Int) -> some View {
    let selected = i == active
    return Button {
      choose(i)
    } label: {
      HStack(spacing: 7) {
        if i < active {
          Image(systemName: "checkmark").font(.subheadline.bold()).foregroundStyle(
            PulseTheme.successText)
        } else {
          Text("\(i+1)").font(.subheadline.bold().monospacedDigit())
        }
        if selected {
          Text(titles[i]).font(.subheadline.weight(.semibold)).lineLimit(1).transition(.opacity)
        }
      }.padding(.horizontal, selected ? 15 : 0).frame(minWidth: 44, minHeight: 44)
        .foregroundStyle(
          selected ? PulseTheme.inverse : i > limit ? PulseTheme.muted : PulseTheme.ink
        )
        .background {
          Capsule().fill(i < active ? PulseTheme.success.opacity(0.13) : PulseTheme.raised)
          if selected {
            Capsule().fill(PulseTheme.ink).matchedGeometryEffect(id: "step", in: track)
          }
        }.overlay { if preview == i { Capsule().strokeBorder(PulseTheme.accent, lineWidth: 2) } }
        .contentShape(Capsule())
    }.buttonStyle(TouchStyle()).id(i)
      .accessibilityLabel("Step \(i+1), \(titles[i])").accessibilityValue(
        i > limit ? "Locked" : i < active ? "Completed" : ""
      )
      .accessibilityAddTraits(selected ? .isSelected : [])
      .onGeometryChange(for: CGRect.self) { [track] in
        $0.frame(in: .named(track))
      } action: {
        frames[i] = $0
      }
      .keyframeAnimator(initialValue: 0.0, trigger: blocked == i ? rejected : 0) {
        [reduced] view, d in
        view.offset(x: reduced ? 0 : d)
      } keyframes: { _ in
        LinearKeyframe(-4, duration: 0.06)
        LinearKeyframe(4, duration: 0.08)
        LinearKeyframe(0, duration: 0.08)
      }
  }
  public var body: some View {
    if !titles.isEmpty {
      ScrollViewReader { reader in
        ScrollView(.horizontal) {
          HStack(spacing: 4) {
            ForEach(titles.indices, id: \.self) { i in
              step(i)
            }
          }.coordinateSpace(name: track)
            .simultaneousGesture(
              DragGesture(minimumDistance: 12).updating($preview) { v, state, _ in
                if enabled && abs(v.translation.width) > abs(v.translation.height) {
                  state = min(limit, stop(v.location.x))
                }
              }.onEnded { v in
                if enabled && abs(v.translation.width) > abs(v.translation.height) {
                  choose(stop(v.location.x))
                }
              }
            )
            .padding(4).background(PulseTheme.panel, in: Capsule()).pulseChange(active)
        }.scrollIndicators(.hidden).onChange(of: active, initial: true) {
          withAnimation(reduced ? nil : PulseTheme.Motion.change) {
            reader.scrollTo(active, anchor: .center)
          }
        }
      }.sensoryFeedback(.selection, trigger: preview ?? active).sensoryFeedback(
        .warning, trigger: rejected)
    }
  }
}
