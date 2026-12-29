import SwiftUI

public struct SecureEntry: View {
  @Binding private var text: String

  private let placeholder: String
  public init(text: Binding<String>, placeholder: String = "Create password") {
    self.placeholder = placeholder
    self._text = text
  }
  public var body: some View {
    VStack(alignment: .leading, spacing: 14) {
      PasswordField(text: $text, placeholder: placeholder).textContentType(.newPassword)
      PasswordStrength(password: text, requirements: true)
    }
  }
}
