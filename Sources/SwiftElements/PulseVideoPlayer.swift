import AVKit
import SwiftUI
import UniformTypeIdentifiers

/// Plays local or remote movies. An empty playlist presents the gallery's silent photo stories.
public struct PulseVideoPlayer: View {
  private let urls: [URL]
  private let ratio: CGFloat
  @State private var index = 0
  @State private var player = AVPlayer()
  @State private var playing = false
  @State private var seconds = 0.0
  @State private var duration = 0.0
  @State private var muted = false
  @State private var seeking = false
  @State private var failed = false
  @Environment(\.scenePhase) private var scene
  private let titles = ["Golden hour", "First light", "Shifting sands"]
  private let order = [1, 0, 2]
  private let lengths = [12.0, 15, 18]
  private var demo: Bool { urls.isEmpty }
  private var count: Int { demo ? 3 : urls.count }
  private var current: Int { min(index, count - 1) }
  private func title(_ i: Int) -> String {
    demo ? titles[i] : urls[i].deletingPathExtension().lastPathComponent
  }
  public init(url: URL, aspectRatio: CGFloat = 16 / 9) {
    self.init(playlist: [url], aspectRatio: aspectRatio)
  }
  public init(playlist: [URL], aspectRatio: CGFloat = 16 / 9) {
    urls = playlist
    ratio = aspectRatio.isFinite && aspectRatio > 0 ? aspectRatio : 16 / 9
  }
  public var body: some View {
    VStack(spacing: 12) {
      Color.black.aspectRatio(ratio, contentMode: .fit).overlay {
        if demo {
          let fraction = seconds / lengths[current]
          let tile = order[(current + min(2, Int(fraction * 3))) % 3]
          MediaArtwork(tile).id(tile).transition(.opacity).pulseChange(tile)
        } else if failed {
          Text("Unable to play this movie.").font(.caption).foregroundStyle(.white)
        } else {
          MovieSurface(player: player)
        }
      }.clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(alignment: .topTrailing) {
          if !demo && !failed {
            Button {
              muted.toggle()
              player.isMuted = muted
            } label: {
              Image(systemName: muted ? "speaker.slash.fill" : "speaker.wave.2.fill").tileIcon(44)
                .foregroundStyle(.white).background(.black.opacity(0.5), in: Circle())
            }.padding(8).accessibilityLabel(muted ? "Unmute" : "Mute")
          }
        }
      HStack(spacing: 0) {
        VStack(alignment: .leading, spacing: 4) {
          Text(title(current)).font(PulseTheme.TypeScale.title).lineLimit(1)
          Text(demo ? "Photo series" : "Video \(current+1) of \(count)").foregroundStyle(
            PulseTheme.muted
          ).font(.caption)
        }
        Spacer(minLength: 2)
        if count > 1 {
          Button {
            select(current - 1)
          } label: {
            Image(systemName: "backward.end.fill").tileIcon(44)
          }.accessibilityLabel("Previous")
        }
        Button {
          toggle()
        } label: {
          Image(systemName: playing ? "pause.fill" : "play.fill").tileIcon(44).foregroundStyle(
            PulseTheme.inverse
          ).background(PulseTheme.ink, in: Circle())
        }.accessibilityLabel(playing ? "Pause" : "Play").disabled(failed)
        if count > 1 {
          Button {
            select(current + 1)
          } label: {
            Image(systemName: "forward.end.fill").tileIcon(44)
          }.accessibilityLabel("Next")
        }
      }
      HStack(spacing: 10) {
        Text(mediaClock(seconds))
        Slider(
          value: $seconds, in: 0...max(0.01, duration),
          onEditingChanged: { editing in
            seeking = editing
            if !editing && !demo {
              player.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
            }
          }
        ).tint(PulseTheme.accent).accessibilityLabel("Playback position").disabled(duration <= 0)
        Text("−" + mediaClock(duration - seconds))
      }.font(.caption.monospacedDigit()).foregroundStyle(PulseTheme.muted)
      if count > 1 {
        Divider()
        VStack(spacing: 4) {
          ForEach(0..<count, id: \.self) { i in
            Button {
              select(i)
            } label: {
              HStack(spacing: 10) {
                if demo {
                  MediaArtwork(order[i]).frame(width: 54, height: 34).clipShape(
                    RoundedRectangle(cornerRadius: 8))
                } else {
                  Image(systemName: "film").frame(width: 34)
                }
                Text(title(i)).font(.subheadline.weight(.medium)).lineLimit(1)
                Spacer()
                if current == i { Image(systemName: "waveform").foregroundStyle(PulseTheme.accent) }
                if demo {
                  Text(mediaClock(lengths[i])).font(.caption.monospacedDigit()).foregroundStyle(
                    PulseTheme.muted)
                }
              }.padding(.horizontal, 8).frame(minHeight: 46).background(
                current == i ? PulseTheme.accent.opacity(0.1) : Color.clear,
                in: RoundedRectangle(cornerRadius: 12))
            }.accessibilityAddTraits(current == i ? .isSelected : [])
          }
        }
      }
    }.buttonStyle(TouchStyle()).mediaPanel(inset: 12).pulseChange(current)
      .task(id: demo ? nil : urls[current]) {
        guard !demo else {
          duration = lengths[current]
          return
        }
        let url = urls[current]
        let scoped = url.startAccessingSecurityScopedResource()
        let item = AVPlayerItem(url: url)
        player.replaceCurrentItem(with: item)
        if playing { player.play() }
        defer {
          if player.currentItem === item {
            player.pause()
            player.replaceCurrentItem(with: nil)
          }
          if scoped { url.stopAccessingSecurityScopedResource() }
        }
        do {
          while !Task.isCancelled {
            try await Task.sleep(for: .milliseconds(125))
            guard player.currentItem === item else { return }
            if item.status == .failed {
              failed = true
              playing = false
              return
            }
            if item.duration.seconds.isFinite { duration = item.duration.seconds }
            if !seeking && item.currentTime().seconds.isFinite {
              seconds = item.currentTime().seconds
            }
            if !seeking && item.status == .readyToPlay {
              playing = player.timeControlStatus != .paused
              muted = player.isMuted
            }
          }
        } catch {}
      }
      .task(id: playing && demo) {
        guard playing && demo else { return }
        do {
          while seconds < duration {
            try await Task.sleep(for: .milliseconds(100))
            if !seeking { seconds = min(duration, seconds + 0.1) }
          }
          playing = false
        } catch {}
      }
      .onChange(of: urls) {
        index = 0
        playing = false
        failed = false
        seconds = 0
        duration = demo ? lengths[0] : 0
        player.pause()
      }
      .onChange(of: scene) {
        if scene != .active {
          playing = false
          player.pause()
        }
      }
      .onDisappear {
        player.pause()
        playing = false
      }
  }
  private func select(_ i: Int) {
    let next = (i + count) % count
    seconds = 0
    if next == current && !demo { player.seek(to: .zero) }
    if next != current {
      duration = demo ? lengths[next] : 0
      index = next
      failed = false
    }
  }
  private func toggle() {
    if duration > 0 && seconds >= duration { select(current) }
    playing.toggle()
    if !demo { if playing { player.play() } else { player.pause() } }
  }
}

// Keep AVKit's full-screen, subtitle and route controls available for actual movies.
private struct MovieSurface: UIViewControllerRepresentable {
  let player: AVPlayer
  func makeUIViewController(context: Context) -> AVPlayerViewController {
    let controller = AVPlayerViewController()
    controller.player = player
    return controller
  }
  func updateUIViewController(_ controller: AVPlayerViewController, context: Context) {
    if controller.player !== player { controller.player = player }
  }
  static func dismantleUIViewController(_ controller: AVPlayerViewController, coordinator: ()) {
    controller.player = nil
  }
}
