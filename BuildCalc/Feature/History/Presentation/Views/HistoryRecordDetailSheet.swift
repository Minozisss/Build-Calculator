import SwiftUI

struct HistoryRecordDetailSheet: View {
    // MARK: - Properties
    let record: CalculationRecord
    let dateText: String
    let estimatedCostText: String?
    let formattedValue: (CalculationItem) -> String
    let onDelete: () -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Body
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(record.type.title.uppercased())
                            .bungeeFont(24)
                            .foregroundStyle(.appWhite)
                        
                        Text(dateText)
                            .bungeeFont(12)
                            .foregroundStyle(.appWhite.opacity(0.92))
                    }
                    
                    Spacer(minLength: 0)
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .black))
                            .foregroundStyle(.appWhite)
                            .frame(width: 38, height: 38)
                            .background(.appBlue.opacity(0.9), in: Circle())
                    }
                    .buttonStyle(.plain)
                }
                .padding(.top, 16)
                
                detailSection(title: "INPUT") {
                    ForEach(record.inputItems) { item in
                        detailRow(title: item.title, value: formattedValue(item))
                    }
                }
                
                detailSection(title: "RESULT") {
                    ForEach(record.resultItems) { item in
                        detailRow(title: item.title, value: formattedValue(item))
                    }
                    
                    if let estimatedCostText {
                        detailRow(title: "Estimated Cost", value: estimatedCostText)
                    }
                }
                
                Button {
                    onDelete()
                    dismiss()
                } label: {
                    Text("DELETE RECORD")
                        .bungeeFont(16)
                        .foregroundStyle(.appWhite)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background {
                            RoundedRectangle(cornerRadius: 18)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 1.00, green: 0.45, blue: 0.36),
                                            Color(red: 0.88, green: 0.18, blue: 0.16)
                                        ],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .overlay {
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(.white.opacity(0.25), lineWidth: 2)
                                }
                        }
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image(.Background.yellow)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .presentationDragIndicator(.visible)
    }
    
    // MARK: - Private Methods
    @ViewBuilder
    private func detailSection<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(title)
                .bungeeFont(18)
                .foregroundStyle(title == "RESULT" ? .yellow : .appWhite)
            
            VStack(spacing: 10) {
                content()
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: 22)
                .fill(.appBlue.opacity(0.94))
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.32),
                                    .white.opacity(0.0)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 22)
                        .stroke(.white.opacity(0.3), lineWidth: 2)
                }
        }
    }
    
    private func detailRow(title: String, value: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(title.uppercased())
                .bungeeFont(12)
                .foregroundStyle(.appWhite)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(value)
                .bungeeFont(12)
                .foregroundStyle(.appWhite)
                .multilineTextAlignment(.trailing)
        }
    }
}

#if DEBUG
#Preview {
    HistoryRecordDetailSheet(
        record: CalculationRecord(
            type: .paint,
            inputItems: [
                CalculationItem(title: "Area", value: 50, unit: "m²"),
                CalculationItem(title: "Coats", value: 2)
            ],
            resultItems: [
                CalculationItem(title: "Total Area", value: 56, unit: "m²"),
                CalculationItem(title: "Paint Volume With Waste", value: 11, unit: "L")
            ],
            primaryResult: CalculationItem(title: "Paint Volume With Waste", value: 11, unit: "L"),
            estimatedCost: 500
        ),
        dateText: "20 OCT 2026, 12:30",
        estimatedCostText: "$500",
        formattedValue: { item in
            CalculatorFormatting.formatValue(item.value, unit: item.unit)
        },
        onDelete: {}
    )
}
#endif
