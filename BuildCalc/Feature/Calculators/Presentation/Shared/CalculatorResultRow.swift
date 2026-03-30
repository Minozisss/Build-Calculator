import SwiftUI

struct CalculatorResultRow: View {
    // MARK: - Properties
    let title: String
    let value: String
    
    // MARK: - Body
    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .bungeeFont(14)
                .foregroundStyle(.appWhite)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            
            Spacer(minLength: 0)
            
            Text(value)
                .bungeeFont(14)
                .foregroundStyle(.appWhite)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
    }
}
