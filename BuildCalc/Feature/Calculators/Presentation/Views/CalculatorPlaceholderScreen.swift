import SwiftUI

struct CalculatorPlaceholderScreen: View {
    // MARK: - Properties
    let calculator: CalculatorType
    let onClose: () -> Void
    
    // MARK: - Body
    var body: some View {
        ZStack {
            Image(.Background.yellow)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                HStack {
                    Spacer()
                    
                    Button {
                        onClose()
                    } label: {
                        Text("Close")
                            .bungeeFont(16)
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
                
                Spacer()
                
                Image(calculator.imageResource)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                
                Text(calculator.title)
                    .bungeeFont(28)
                    .foregroundStyle(.appWhite)
                    .multilineTextAlignment(.center)
                
                Text("Screen in progress")
                    .bungeeFont(16)
                    .foregroundStyle(.appWhite)
                
                Spacer()
            }
        }
    }
}
