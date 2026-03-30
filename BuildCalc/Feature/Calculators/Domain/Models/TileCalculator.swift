import Foundation

struct TileCalculatorInput: CalculatorInputData {
    let surfaceWidth: Double
    let surfaceHeight: Double
    let tileWidth: Double
    let tileHeight: Double
    let wastePercent: Double
    let pricePerSquareMeter: Double?
    let pricePerBox: Double?
    
    var type: CalculatorType { .tile }
    
    var inputItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Surface Width", value: surfaceWidth, unit: "m"),
            .init(title: "Surface Height", value: surfaceHeight, unit: "m"),
            .init(title: "Tile Width", value: tileWidth, unit: "m"),
            .init(title: "Tile Height", value: tileHeight, unit: "m"),
            .init(title: "Waste Percent", value: wastePercent, unit: "%")
        ]
        
        if let pricePerSquareMeter {
            items.append(.init(title: "Price Per Square Meter", value: pricePerSquareMeter, unit: "currency"))
        }
        
        if let pricePerBox {
            items.append(.init(title: "Price Per Box", value: pricePerBox, unit: "currency"))
        }
        
        return items
    }
}

struct TileCalculatorResult: CalculatorResultData {
    let surfaceArea: Double
    let tileCount: Double
    let areaWithWaste: Double
    let estimatedCost: Double?
    
    var primaryResult: CalculationItem {
        CalculationItem(title: "Tile Count", value: tileCount, unit: "pcs")
    }
    
    var resultItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Surface Area", value: surfaceArea, unit: "m²"),
            .init(title: "Tile Count", value: tileCount, unit: "pcs"),
            .init(title: "Area With Waste", value: areaWithWaste, unit: "m²")
        ]
        
        if let estimatedCost {
            items.append(.init(title: "Estimated Cost", value: estimatedCost, unit: "currency"))
        }
        
        return items
    }
}
