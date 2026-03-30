import Foundation

struct FlooringCalculationUseCase: CalculationUseCase {
    func execute(input: FlooringCalculatorInput) -> FlooringCalculatorResult {
        let floorArea = CalculationFormula.normalized(input.roomWidth) * CalculationFormula.normalized(input.roomLength)
        let areaWithWaste = floorArea * CalculationFormula.wasteMultiplier(for: input.wastePercent)
        let packageCount = CalculationFormula.roundedUp(
            CalculationFormula.division(areaWithWaste, by: input.packageCoverage)
        )
        let estimatedCost = input.pricePerPackage.map { CalculationFormula.normalized($0) * packageCount }
        
        return FlooringCalculatorResult(
            floorArea: floorArea,
            packageCount: packageCount,
            areaWithWaste: areaWithWaste,
            estimatedCost: estimatedCost
        )
    }
}
