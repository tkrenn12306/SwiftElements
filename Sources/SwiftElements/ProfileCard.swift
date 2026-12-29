import SwiftUI

public struct ProfileCard: View {
  private let name: String
  private let handle: String
  private let avatar: Image
  private let posts: Int
  private let followers: Int
  @Binding private var following: Bool
  @Environment(\.pulseReducedMotion) private var reduced
  public init(
    name: String, handle: String, avatar: Image, posts: Int, followers: Int,
    following: Binding<Bool>
  ) {
    self.name = name
    self.handle = handle
    self.avatar = avatar
    self.posts = posts
    self.followers = followers
    self._following = following
  }
  public var body: some View {
    Card {
      VStack(spacing: 18) {
        HStack(spacing: 14) {
          avatar.resizable().foregroundStyle(PulseTheme.accent.gradient).scaledToFill().frame(
            width: 64, height: 64
          ).clipShape(Circle())
          VStack(alignment: .leading, spacing: PulseTheme.Space.xs) {
            Text(name).font(.title3.bold())
            Text(handle).font(PulseTheme.TypeScale.detail).foregroundStyle(PulseTheme.muted)
          }
        }
        HStack(spacing: 28) {
          VStack {
            Text(posts.formatted()).font(PulseTheme.TypeScale.title)
            Text("Posts").font(PulseTheme.TypeScale.caption).foregroundStyle(PulseTheme.muted)
          }
          VStack {
            Text(followers.formatted()).font(PulseTheme.TypeScale.title).contentTransition(
              .numericText())
            Text("Followers").font(PulseTheme.TypeScale.caption).foregroundStyle(PulseTheme.muted)
          }
        }
        Button {
          following.toggle()
        } label: {
          Label(following ? "Following" : "Follow", systemImage: following ? "checkmark" : "plus")
            .frame(maxWidth: .infinity).cardControl()
        }.buttonStyle(TouchStyle())
      }.frame(maxWidth: .infinity).padding(.top, 8).background(alignment: .top) {
        LinearGradient(
          colors: [PulseTheme.accent.opacity(0.16), .clear], startPoint: .top, endPoint: .bottom
        ).frame(height: 110).padding(-20)
      }
    }.pulseChange(following)
  }
}
