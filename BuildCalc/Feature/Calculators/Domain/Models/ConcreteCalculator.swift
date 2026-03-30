import Foundation

struct ConcreteCalculatorInput: CalculatorInputData {
    let surfaceWidth: Double
    let surfaceLength: Double
    let thickness: Double
    let wastePercent: Double
    let pricePerCubicMeter: Double?
    
    var type: CalculatorType { .concrete }
    
    var inputItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Surface Width", value: surfaceWidth, unit: "m"),
            .init(title: "Surface Length", value: surfaceLength, unit: "m"),
            .init(title: "Thickness", value: thickness, unit: "m"),
            .init(title: "Waste Percent", value: wastePercent, unit: "%")
        ]
        
        if let pricePerCubicMeter {
            items.append(.init(title: "Price Per Cubic Meter", value: pricePerCubicMeter, unit: "currency"))
        }
        
        return items
    }
}

struct ConcreteCalculatorResult: CalculatorResultData {
    let volume: Double
    let volumeWithWaste: Double
    let estimatedCost: Double?
    
    var primaryResult: CalculationItem {
        CalculationItem(title: "Volume With Waste", value: volumeWithWaste, unit: "m³")
    }
    
    var resultItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Volume", value: volume, unit: "m³"),
            .init(title: "Volume With Waste", value: volumeWithWaste, unit: "m³")
        ]
        
        if let estimatedCost {
            items.append(.init(title: "Estimated Cost", value: estimatedCost, unit: "currency"))
        }
        
        return items
    }
}
