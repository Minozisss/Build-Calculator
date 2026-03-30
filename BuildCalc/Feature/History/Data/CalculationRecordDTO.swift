import Foundation
import SwiftData

struct CalculationItemDTO: Codable {
    let title: String
    let value: Double
    let unit: String?
}

@Model
final class CalculationRecordDTO {
    @Attribute(.unique) var id: UUID
    var typeRawValue: String
    var createdAt: Date
    var inputItems: [CalculationItemDTO]
    var resultItems: [CalculationItemDTO]
    var primaryResult: CalculationItemDTO
    var estimatedCost: Double?
    
    init(
        id: UUID,
        typeRawValue: String,
        createdAt: Date,
        inputItems: [CalculationItemDTO],
        resultItems: [CalculationItemDTO],
        primaryResult: CalculationItemDTO,
        estimatedCost: Double?
    ) {
        self.id = id
        self.typeRawValue = typeRawValue
        self.createdAt = createdAt
        self.inputItems = inputItems
        self.resultItems = resultItems
        self.primaryResult = primaryResult
        self.estimatedCost = estimatedCost
    }
}

extension CalculationItemDTO {
    init(item: CalculationItem) {
        self.title = item.title
        self.value = item.value
        self.unit = item.unit
    }
    
    var domainModel: CalculationItem {
        CalculationItem(title: title, value: value, unit: unit)
    }
}

extension CalculationRecordDTO {
    convenience init(record: CalculationRecord) {
        self.init(
            id: record.id,
            typeRawValue: record.type.rawValue,
            createdAt: record.createdAt,
            inputItems: record.inputItems.map(CalculationItemDTO.init(item:)),
            resultItems: record.resultItems.map(CalculationItemDTO.init(item:)),
            primaryResult: CalculationItemDTO(item: record.primaryResult),
            estimatedCost: record.estimatedCost
        )
    }
    
    var domainModel: CalculationRecord {
        CalculationRecord(
            id: id,
            type: CalculatorType(rawValue: typeRawValue) ?? .paint,
            createdAt: createdAt,
            inputItems: inputItems.map(\.domainModel),
            resultItems: resultItems.map(\.domainModel),
            primaryResult: primaryResult.domainModel,
            estimatedCost: estimatedCost
        )
    }
}
