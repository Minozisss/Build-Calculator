import Foundation

struct WallpaperCalculatorInput: CalculatorInputData {
    let wallWidth: Double
    let wallHeight: Double
    let wallCount: Double
    let rollCoverage: Double
    let wastePercent: Double
    let pricePerRoll: Double?
    
    var type: CalculatorType { .wallpaper }
    
    var inputItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Wall Width", value: wallWidth, unit: "m"),
            .init(title: "Wall Height", value: wallHeight, unit: "m"),
            .init(title: "Wall Count", value: wallCount),
            .init(title: "Roll Coverage", value: rollCoverage, unit: "m²"),
            .init(title: "Waste Percent", value: wastePercent, unit: "%")
        ]
        
        if let pricePerRoll {
            items.append(.init(title: "Price Per Roll", value: pricePerRoll, unit: "currency"))
        }
        
        return items
    }
}

struct WallpaperCalculatorResult: CalculatorResultData {
    let totalWallArea: Double
    let rollCount: Double
    let areaWithWaste: Double
    let estimatedCost: Double?
    
    var primaryResult: CalculationItem {
        CalculationItem(title: "Roll Count", value: rollCount, unit: "rolls")
    }
    
    var resultItems: [CalculationItem] {
        var items: [CalculationItem] = [
            .init(title: "Total Wall Area", value: totalWallArea, unit: "m²"),
            .init(title: "Roll Count", value: rollCount, unit: "rolls"),
            .init(title: "Area With Waste", value: areaWithWaste, unit: "m²")
        ]
        
        if let estimatedCost {
            items.append(.init(title: "Estimated Cost", value: estimatedCost, unit: "currency"))
        }
        
        return items
    }
}
