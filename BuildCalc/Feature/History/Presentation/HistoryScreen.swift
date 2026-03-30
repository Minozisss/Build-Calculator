import SwiftUI

struct HistoryScreen: View {
    // MARK: - Properties
    @ObservedObject var viewModel: HistoryViewModel
    @State private var selectedRecord: CalculationRecord?
    
    // MARK: - Body
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 14) {
                Text("HISTORY")
                    .bungeeFont(32)
                    .foregroundStyle(.appWhite)
                    .shadow(color: .black.opacity(0.25), radius: 0, x: 0, y: 4)
                    .padding(.top, 12)
                
                if viewModel.records.isEmpty {
                    VStack(spacing: 14) {
                        Image(systemName: "tray")
                            .font(.system(size: 52, weight: .black))
                            .foregroundStyle(.appWhite)
                            .shadow(color: .black.opacity(0.2), radius: 0, x: 0, y: 4)
                        
                        Text("SAVED LIST IS EMPTY")
                            .bungeeFont(18)
                            .foregroundStyle(.appWhite)
                            .multilineTextAlignment(.center)
                        
                        Text("Calculated results will appear here after saving.")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.appWhite.opacity(0.92))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 72)
                    .padding(.horizontal, 26)
                    .padding(.bottom, 110)
                } else {
                    VStack(spacing: 14) {
                        ForEach(viewModel.records) { record in
                            HistoryRecordCardView(
                            record: record,
                            dateText: viewModel.formattedDate(record.createdAt),
                            summaryText: viewModel.summaryText(for: record),
                            resultText: viewModel.primaryResultText(for: record),
                            onShowDetails: {
                                selectedRecord = record
                            }
                        ) {
                            viewModel.delete(record)
                        }
                        }
                    }
                    .padding(.horizontal, 26)
                    .padding(.bottom, 110)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image(.Background.yellow)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .sheet(item: $selectedRecord) { record in
            HistoryRecordDetailSheet(
                record: record,
                dateText: viewModel.formattedDateTime(record.createdAt),
                estimatedCostText: viewModel.estimatedCostText(for: record),
                formattedValue: { item in
                    viewModel.detailText(for: item)
                },
                onDelete: {
                    viewModel.delete(record)
                    selectedRecord = nil
                }
            )
        }
    }
}

#if DEBUG
#Preview {
    let repository = InMemoryCalculationHistoryRepositoryImpl(
        records: [
            CalculationRecord(
                type: .paint,
                inputItems: [
                    CalculationItem(title: "Area", value: 50, unit: "m²"),
                    CalculationItem(title: "Coats", value: 2)
                ],
                resultItems: [
                    CalculationItem(title: "Paint Volume With Waste", value: 11, unit: "L")
                ],
                primaryResult: CalculationItem(title: "Paint Volume With Waste", value: 11, unit: "L"),
                estimatedCost: 500
            )
        ]
    )
    
    HistoryScreen(
        viewModel: HistoryViewModel(
            useCases: HistoryUseCases(repository: repository),
            dateFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy"
                return formatter
            }(),
            dateTimeFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy, HH:mm"
                return formatter
            }()
        )
    )
}

#Preview("Empty") {
    HistoryScreen(
        viewModel: HistoryViewModel(
            useCases: HistoryUseCases(repository: InMemoryCalculationHistoryRepositoryImpl()),
            dateFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy"
                return formatter
            }(),
            dateTimeFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy, HH:mm"
                return formatter
            }()
        )
    )
}
#endif
