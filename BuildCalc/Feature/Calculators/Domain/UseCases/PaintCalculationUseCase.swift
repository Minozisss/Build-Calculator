import Foundation

struct PaintCalculationUseCase: CalculationUseCase {
    func execute(input: PaintCalculatorInput) -> PaintCalculatorResult {
        let explicitArea = CalculationFormula.normalized(input.area)
        let wallArea = CalculationFormula.normalized(input.wallWidth) * CalculationFormula.normalized(input.wallHeight)
        let totalArea = explicitArea > 0 ? explicitArea : wallArea
        let coats = max(input.coats, 1)
        let paintVolume = CalculationFormula.division(totalArea * coats, by: input.coveragePerLiter)
        let paintVolumeWithWaste = paintVolume * CalculationFormula.wasteMultiplier(for: input.wastePercent)
        let estimatedCost = input.pricePerLiter.map { CalculationFormula.normalized($0) * paintVolumeWithWaste }
        
        return PaintCalculatorResult(
            totalArea: totalArea,
            paintVolume: paintVolume,
            paintVolumeWithWaste: paintVolumeWithWaste,
            estimatedCost: estimatedCost
        )
    }
}
