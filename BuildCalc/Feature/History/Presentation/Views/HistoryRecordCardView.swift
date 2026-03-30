import SwiftUI

struct HistoryRecordCardView: View {
    // MARK: - Properties
    let record: CalculationRecord
    let dateText: String
    let summaryText: String
    let resultText: String
    let onShowDetails: () -> Void
    let onDelete: () -> Void
    
    // MARK: - Body
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(record.type.shortTitle.uppercased())
                    .bungeeFont(18)
                    .foregroundStyle(.appWhite)
                
                Text(dateText)
                    .bungeeFont(12)
                    .foregroundStyle(.appWhite)
                
                Spacer(minLength: 0)
                
                Text(summaryText)
                    .bungeeFont(12)
                    .foregroundStyle(.appWhite)
            }
            
            Spacer(minLength: 0)
            
            VStack(alignment: .trailing, spacing: 12) {
                Button {
                    onShowDetails()
                } label: {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color(red: 1.00, green: 0.77, blue: 0.27),
                                    Color(red: 0.96, green: 0.54, blue: 0.06)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 30, height: 30)
                        .overlay {
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12, weight: .black))
                                .foregroundStyle(.appWhite)
                        }
                }
                .buttonStyle(.plain)
                
                Spacer(minLength: 0)
                
                Text(resultText)
                    .bungeeFont(16)
                    .foregroundStyle(.appWhite)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity, minHeight: 98)
        .background {
            RoundedRectangle(cornerRadius: 14)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.20, green: 0.56, blue: 0.96),
                            Color(red: 0.11, green: 0.48, blue: 0.96)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(.white.opacity(0.22), lineWidth: 2)
                }
        }
        .contextMenu {
            Button("Delete", role: .destructive) {
                onDelete()
            }
        }
    }
}
