import SwiftUI

public struct PINInput: View {
  @Binding private var code: String
  private let length: Int
  private let onComplete: (String) -> Void

  public init(
    code: Binding<String>, length: Int = 4, onComplete: @escaping (String) -> Void = { _ in }
  ) {
    self._code = code
    self.length = min(12, max(1, length))
    self.onComplete = onComplete
  }
  public var body: some View {
    CodeBoxes(code: $code, length: length, secure: true, onComplete: onComplete).privacySensitive()
  }
}
