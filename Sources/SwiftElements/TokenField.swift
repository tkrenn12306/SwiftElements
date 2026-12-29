import SwiftUI

public struct TokenField: View {
  @Binding private var tokens: [String]
  private let limit: Int?
  private let placeholder: String

  public init(tokens: Binding<[String]>, limit: Int? = nil, placeholder: String = "Add recipient") {
    self._tokens = tokens
    self.limit = limit
    self.placeholder = placeholder
  }
  public var body: some View {
    TokenEditor(tokens: $tokens, tags: false, limit: limit, placeholder: placeholder)
  }
}
