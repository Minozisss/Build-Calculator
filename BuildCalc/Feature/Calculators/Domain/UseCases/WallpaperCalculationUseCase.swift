import Foundation

struct WallpaperCalculationUseCase: CalculationUseCase {
    func execute(input: WallpaperCalculatorInput) -> WallpaperCalculatorResult {
        let totalWallArea = CalculationFormula.normalized(input.wallWidth)
            * CalculationFormula.normalized(input.wallHeight)
            * CalculationFormula.normalized(input.wallCount)
        let areaWithWaste = totalWallArea * CalculationFormula.wasteMultiplier(for: input.wastePercent)
        let rollCount = CalculationFormula.roundedUp(
            CalculationFormula.division(areaWithWaste, by: input.rollCoverage)
        )
        let estimatedCost = input.pricePerRoll.map { CalculationFormula.normalized($0) * rollCount }
        
        return WallpaperCalculatorResult(
            totalWallArea: totalWallArea,
            rollCount: rollCount,
            areaWithWaste: areaWithWaste,
            estimatedCost: estimatedCost
        )
    }
}
