import Foundation

struct CalculationRecord: Identifiable, Hashable {
    let id: UUID
    let type: CalculatorType
    let createdAt: Date
    let inputItems: [CalculationItem]
    let resultItems: [CalculationItem]
    let primaryResult: CalculationItem
    let estimatedCost: Double?
    
    init(
        id: UUID = UUID(),
        type: CalculatorType,
        createdAt: Date = .now,
        inputItems: [CalculationItem],
        resultItems: [CalculationItem],
        primaryResult: CalculationItem,
        estimatedCost: Double?
    ) {
        self.id = id
        self.type = type
        self.createdAt = createdAt
        self.inputItems = inputItems
        self.resultItems = resultItems
        self.primaryResult = primaryResult
        self.estimatedCost = estimatedCost
    }
    
    init(
        id: UUID = UUID(),
        createdAt: Date = .now,
        input: some CalculatorInputData,
        result: some CalculatorResultData
    ) {
        self.id = id
        self.type = input.type
        self.createdAt = createdAt
        self.inputItems = input.inputItems
        self.resultItems = result.resultItems
        self.primaryResult = result.primaryResult
        self.estimatedCost = result.estimatedCost
    }
}
