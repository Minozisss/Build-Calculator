import SwiftUI

struct CalculatorHeaderView: View {
    // MARK: - Properties
    let title: String
    let action: () -> Void
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Spacer()
                
                Button {
                    action()
                } label: {
                    Text("CLOSE")
                        .bungeeFont(14)
                        .foregroundStyle(.appWhite)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background {
                            Capsule()
                                .fill(.appBlue)
                        }
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            
            Text(title)
                .bungeeFont(28)
                .foregroundStyle(.appWhite)
                .multilineTextAlignment(.center)
                .shadow(color: .black.opacity(0.25), radius: 0, x: 0, y: 4)
        }
    }
}
