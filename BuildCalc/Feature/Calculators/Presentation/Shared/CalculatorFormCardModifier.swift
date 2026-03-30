import SwiftUI

struct CalculatorFormCardModifier: ViewModifier {
    let onTap: () -> Void
    
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 18)
            .padding(.vertical, 22)
            .background {
                RoundedRectangle(cornerRadius: 28)
                    .fill(Color(red: 0, green: 127.0 / 255.0, blue: 1))
                    .overlay {
                        RoundedRectangle(cornerRadius: 28)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        .white.opacity(0.32),
                                        .white.opacity(0)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 28)
                            .stroke(.white.opacity(0.45), lineWidth: 3)
                    }
                    .contentShape(RoundedRectangle(cornerRadius: 28))
                    .onTapGesture {
                        onTap()
                    }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
    }
}

extension View {
    func calculatorFormCardStyle(onTap: @escaping () -> Void) -> some View {
        modifier(CalculatorFormCardModifier(onTap: onTap))
    }
}
