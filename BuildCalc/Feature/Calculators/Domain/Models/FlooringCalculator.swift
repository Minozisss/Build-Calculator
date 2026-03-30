import Foundation

struct FlooringCalculatorInput: CalculatorInputData {
    let roomWidth: Double
    let roomLength: Double
    let packageCoverage: Double
    let wastePercent: Double
    let pricePerPackage: Double?
    
    var type: CalculatorType { .flooring }
    
    var inputItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Room Width", value: roomWidth, unit: "m"),
            .init(title: "Room Length", value: roomLength, unit: "m"),
            .init(title: "Package Coverage", value: packageCoverage, unit: "m²"),
            .init(title: "Waste Percent", value: wastePercent, unit: "%")
        ]
        
        if let pricePerPackage {
            items.append(.init(title: "Price Per Package", value: pricePerPackage, unit: "currency"))
        }
        
        return items
    }
}

struct FlooringCalculatorResult: CalculatorResultData {
    let floorArea: Double
    let packageCount: Double
    let areaWithWaste: Double
    let estimatedCost: Double?
    
    var primaryResult: CalculationItem {
        CalculationItem(title: "Package Count", value: packageCount, unit: "pkg")
    }
    
    var resultItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Floor Area", value: floorArea, unit: "m²"),
            .init(title: "Package Count", value: packageCount, unit: "pkg"),
            .init(title: "Area With Waste", value: areaWithWaste, unit: "m²")
        ]
        
        if let estimatedCost {
            items.append(.init(title: "Estimated Cost", value: estimatedCost, unit: "currency"))
        }
        
        return items
    }
}
