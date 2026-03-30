import Foundation

struct TileCalculationUseCase: CalculationUseCase {
    func execute(input: TileCalculatorInput) -> TileCalculatorResult {
        let surfaceArea = CalculationFormula.normalized(input.surfaceWidth) * CalculationFormula.normalized(input.surfaceHeight)
        let areaWithWaste = surfaceArea * CalculationFormula.wasteMultiplier(for: input.wastePercent)
        let tileArea = CalculationFormula.normalized(input.tileWidth) * CalculationFormula.normalized(input.tileHeight)
        let tileCount = CalculationFormula.roundedUp(
            CalculationFormula.division(areaWithWaste, by: tileArea)
        )
        let estimatedCost = input.pricePerSquareMeter.map { CalculationFormula.normalized($0) * areaWithWaste }
        
        return TileCalculatorResult(
            surfaceArea: surfaceArea,
            tileCount: tileCount,
            areaWithWaste: areaWithWaste,
            estimatedCost: estimatedCost
        )
    }
}
