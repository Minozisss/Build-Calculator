import SwiftUI

struct SettingButton: View {
    // MARK: - Properties
    let title: String
    let action: () -> Void
    
    // MARK: - Body
    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .bungeeFont(title == "TERMS" ? 28 : 24)
                .multilineTextAlignment(.center)
                .foregroundStyle(.appWhite)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
                .frame(width: 278, height: 86)
                .background {
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.50, green: 0.73, blue: 1.00),
                                    Color(red: 0.22, green: 0.50, blue: 0.96)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .overlay {
                            Capsule()
                                .strokeBorder(
                                    LinearGradient(
                                        colors: [
                                            .white.opacity(0.75),
                                            .white.opacity(0.20)
                                        ],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    ),
                                    lineWidth: 3
                                )
                        }
                        .overlay(alignment: .bottom) {
                            Capsule()
                                .inset(by: 6)
                                .stroke(Color(red: 0.10, green: 0.30, blue: 0.75).opacity(0.55), lineWidth: 4)
                        }
                }
                .shadow(color: .black.opacity(0.20), radius: 0, x: 0, y: 5)
        }
        .buttonStyle(.plain)
    }
}
