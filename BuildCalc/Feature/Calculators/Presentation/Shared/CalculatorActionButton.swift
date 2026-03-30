import SwiftUI

struct CalculatorActionButton: View {
    // MARK: - Properties
    let title: String
    let isEnabled: Bool
    let action: () -> Void
    
    // MARK: - Body
    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .bungeeFont(14)
                .foregroundStyle(.appWhite.opacity(isEnabled ? 1 : 0.65))
                .frame(maxWidth: .infinity)
                .frame(height: 58)
                .background {
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: isEnabled
                                    ? [
                                        Color(red: 0.50, green: 0.73, blue: 1.00),
                                        Color(red: 0.22, green: 0.50, blue: 0.96)
                                    ]
                                    : [
                                        Color(red: 0.55, green: 0.63, blue: 0.75),
                                        Color(red: 0.42, green: 0.49, blue: 0.62)
                                    ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay {
                            Capsule()
                                .stroke(.white.opacity(isEnabled ? 0.45 : 0.18), lineWidth: 2)
                        }
                }
                .shadow(color: .black.opacity(isEnabled ? 0.18 : 0.06), radius: 0, x: 0, y: 4)
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}
