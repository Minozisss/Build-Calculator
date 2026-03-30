import SwiftUI

struct CalculatorCardView: View {
    // MARK: - Properties
    let calculator: CalculatorType
    let action: () -> Void
    
    // MARK: - Body
    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: 14) {
                Image(calculator.imageResource)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 72, height: 72)
                    .padding(8)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(.appWhite)
                    }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(calculator.title.uppercased())
                        .bungeeFont(14)
                        .foregroundStyle(.appWhite)
                        .multilineTextAlignment(.leading)
                    
                    Text(calculator.cardDescription.uppercased())
                        .bungeeFont(10)
                        .foregroundStyle(.appWhite)
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                }
                
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, minHeight: 96)
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.37, green: 0.62, blue: 0.96),
                                Color(red: 0.28, green: 0.52, blue: 0.90)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(.white.opacity(0.35), lineWidth: 2)
                    }
            }
            .shadow(color: .black.opacity(0.12), radius: 0, x: 0, y: 4)
        }
        .buttonStyle(.plain)
    }
}
