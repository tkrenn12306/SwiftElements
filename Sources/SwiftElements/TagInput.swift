import SwiftUI

public struct TagInput: View {
  @Binding private var tags: [String]
  private let limit: Int?
  private let placeholder: String

  public init(tags: Binding<[String]>, limit: Int? = nil, placeholder: String = "Add tag") {
    self._tags = tags
    self.limit = limit
    self.placeholder = placeholder
  }
  public var body: some View {
    TokenEditor(tokens: $tags, tags: true, limit: limit, placeholder: placeholder)
  }
}
