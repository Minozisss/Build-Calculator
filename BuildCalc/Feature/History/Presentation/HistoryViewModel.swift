import Foundation
import Combine

final class HistoryViewModel: ObservableObject {
    // MARK: - Dependencies
    private let observeRecordsUseCase: ObserveCalculationHistoryUseCase
    private let fetchRecordsUseCase: FetchCalculationHistoryUseCase
    private let deleteRecordUseCase: DeleteCalculationHistoryRecordUseCase
    private let dateFormatter: DateFormatter
    private let dateTimeFormatter: DateFormatter
    
    // MARK: - Properties
    @Published private(set) var records: [CalculationRecord] = []
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        useCases: HistoryUseCases,
        dateFormatter: DateFormatter,
        dateTimeFormatter: DateFormatter
    ) {
        self.observeRecordsUseCase = useCases.observeRecords
        self.fetchRecordsUseCase = useCases.fetchRecords
        self.deleteRecordUseCase = useCases.deleteRecord
        self.dateFormatter = dateFormatter
        self.dateTimeFormatter = dateTimeFormatter
        bind()
        records = fetchRecordsUseCase.execute()
    }
    
    // MARK: - Methods
    func delete(_ record: CalculationRecord) {
        deleteRecordUseCase.execute(record)
    }
    
    func formattedDate(_ date: Date) -> String {
        dateFormatter.string(from: date).uppercased()
    }
    
    func formattedDateTime(_ date: Date) -> String {
        dateTimeFormatter.string(from: date).uppercased()
    }
    
    func summaryText(for record: CalculationRecord) -> String {
        switch record.type {
        case .paint:
            let areaValue = record.inputItems.first { $0.title == "Area" }?.value
            let coatsValue = record.inputItems.first { $0.title == "Coats" }?.value
            
            let areaText = CalculatorFormatting.formatValue(areaValue, unit: "M", maximumFractionDigits: 0)
            let coatsText = CalculatorFormatting.formatValue(coatsValue, unit: "P", maximumFractionDigits: 0)
            
            return "\(areaText), \(coatsText)"
        case .tile, .flooring, .wallpaper, .concrete:
            return record.inputItems
                .prefix(2)
                .map {
                    CalculatorFormatting.formatValue(
                        $0.value,
                        unit: abbreviatedUnit($0.unit),
                        maximumFractionDigits: 0
                    )
                }
                .joined(separator: ", ")
        }
    }
    
    func primaryResultText(for record: CalculationRecord) -> String {
        CalculatorFormatting.formatValue(
            record.primaryResult.value,
            unit: abbreviatedUnit(record.primaryResult.unit),
            maximumFractionDigits: 0
        )
    }
    
    func detailText(for item: CalculationItem, currency: Bool = false) -> String {
        CalculatorFormatting.formatValue(
            item.value,
            unit: currency ? nil : item.unit,
            maximumFractionDigits: 2,
            currency: currency
        )
    }
    
    func estimatedCostText(for record: CalculationRecord) -> String? {
        guard let estimatedCost = record.estimatedCost else { return nil }
        
        return CalculatorFormatting.formatValue(
            estimatedCost,
            maximumFractionDigits: 2,
            currency: true
        )
    }
    
    // MARK: - Private Methods
    private func bind() {
        observeRecordsUseCase.execute()
            .receive(on: DispatchQueue.main)
            .assign(to: &$records)
    }
    
    private func abbreviatedUnit(_ unit: String?) -> String? {
        switch unit {
        case "m²":
            return "M"
        case "L":
            return "L"
        case "m³":
            return "M³"
        case "pkg":
            return "PKG"
        case "rolls":
            return "R"
        case "pcs":
            return "PCS"
        case "%":
            return "%"
        default:
            return unit
        }
    }
}
