import SwiftUI

public struct PasswordStrength: View {
  private let password: String
  private let requirements: Bool

  public init(password: String, requirements: Bool = false) {
    self.password = password
    self.requirements = requirements
  }
  public var body: some View {
    let tests = [
      password.count >= 10, password.contains(where: { $0.isUppercase }),
      password.contains(where: { $0.isNumber }),
      password.contains(where: { $0.isPunctuation || $0.isSymbol }),
    ]
    let score = tests.filter { $0 }.count
    let color = score < 2 ? PulseTheme.danger : score < 4 ? PulseTheme.accent : PulseTheme.success
    VStack(alignment: .leading, spacing: 10) {
      HStack {
        ForEach(0..<4, id: \.self) { i in
          Capsule().fill(i < score ? color : PulseTheme.raised).frame(height: 6)
        }
      }
      Text("\(score) of 4 requirements met").font(.caption.weight(.medium)).foregroundStyle(
        PulseTheme.muted)
      if requirements {
        ForEach(tests.indices, id: \.self) { i in
          Label(
            ["10 characters", "Uppercase letter", "Number", "Special character"][i],
            systemImage: tests[i] ? "checkmark.circle.fill" : "circle"
          )
          .foregroundStyle(tests[i] ? PulseTheme.successText : PulseTheme.muted).font(
            PulseTheme.TypeScale.detail)
        }
      }
    }.padding(.horizontal, 5).padding(.vertical, 6).pulseChange(score)
  }
}
