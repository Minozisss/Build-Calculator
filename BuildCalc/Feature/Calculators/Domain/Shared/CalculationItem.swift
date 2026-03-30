import Foundation

struct CalculationItem: Identifiable, Hashable {
    let id: UUID
    let title: String
    let value: Double
    let unit: String?
    
    init(
        id: UUID = UUID(),
        title: String,
        value: Double,
        unit: String? = nil
    ) {
        self.id = id
        self.title = title
        self.value = value
        self.unit = unit
    }
}

protocol CalculatorInputData {
    var type: CalculatorType { get }
    var inputItems: [CalculationItem] { get }
}

protocol CalculatorResultData {
    var resultItems: [CalculationItem] { get }
    var primaryResult: CalculationItem { get }
    var estimatedCost: Double? { get }
}
