import Foundation

struct PaintCalculatorInput: CalculatorInputData {
    let area: Double
    let wallWidth: Double
    let wallHeight: Double
    let coats: Double
    let coveragePerLiter: Double
    let wastePercent: Double
    let pricePerLiter: Double?
    
    var type: CalculatorType { .paint }
    
    var inputItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Area", value: area, unit: "m²"),
            .init(title: "Wall Width", value: wallWidth, unit: "m"),
            .init(title: "Wall Height", value: wallHeight, unit: "m"),
            .init(title: "Coats", value: coats),
            .init(title: "Coverage Per Liter", value: coveragePerLiter, unit: "m²/L"),
            .init(title: "Waste Percent", value: wastePercent, unit: "%")
        ]
        
        if let pricePerLiter {
            items.append(.init(title: "Price Per Liter", value: pricePerLiter, unit: "currency"))
        }
        
        return items
    }
}

struct PaintCalculatorResult: CalculatorResultData {
    let totalArea: Double
    let paintVolume: Double
    let paintVolumeWithWaste: Double
    let estimatedCost: Double?
    
    var primaryResult: CalculationItem {
        CalculationItem(title: "Paint Volume With Waste", value: paintVolumeWithWaste, unit: "L")
    }
    
    var resultItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Total Area", value: totalArea, unit: "m²"),
            .init(title: "Paint Volume", value: paintVolume, unit: "L"),
            .init(title: "Paint Volume With Waste", value: paintVolumeWithWaste, unit: "L")
        ]
        
        if let estimatedCost {
            items.append(.init(title: "Estimated Cost", value: estimatedCost, unit: "currency"))
        }
        
        return items
    }
}
