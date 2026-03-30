import Foundation

struct ConcreteCalculationUseCase: CalculationUseCase {
    func execute(input: ConcreteCalculatorInput) -> ConcreteCalculatorResult {
        let volume = CalculationFormula.normalized(input.surfaceWidth)
            * CalculationFormula.normalized(input.surfaceLength)
            * CalculationFormula.normalized(input.thickness)
        let volumeWithWaste = volume * CalculationFormula.wasteMultiplier(for: input.wastePercent)
        let estimatedCost = input.pricePerCubicMeter.map { CalculationFormula.normalized($0) * volumeWithWaste }
        
        return ConcreteCalculatorResult(
            volume: volume,
            volumeWithWaste: volumeWithWaste,
            estimatedCost: estimatedCost
        )
    }
}
