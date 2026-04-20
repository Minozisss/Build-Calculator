import Testing
@testable import BuildCalc

struct ConcreteCalculationUseCaseTests {
    private let tolerance = 0.001
    
    @Test func calculatesConcreteVolumeAndCost() async throws {
        let useCase = ConcreteCalculationUseCase()
        let input = ConcreteCalculatorInput(
            surfaceWidth: 4,
            surfaceLength: 5,
            thickness: 0.2,
            wastePercent: 10,
            pricePerCubicMeter: 100
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.volume - 4.0) < tolerance)
        #expect(abs(result.volumeWithWaste - 4.4) < tolerance)
        
        guard let estimatedCost = result.estimatedCost else {
            Issue.record("Expected estimatedCost to be non-nil")
            return
        }
        
        #expect(abs(estimatedCost - 440) < tolerance)
    }
    
    @Test func returnsNilEstimatedCostWhenPriceIsMissing() async throws {
        let useCase = ConcreteCalculationUseCase()
        let input = ConcreteCalculatorInput(
            surfaceWidth: 4,
            surfaceLength: 5,
            thickness: 0.2,
            wastePercent: 10,
            pricePerCubicMeter: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.volume - 4.0) < tolerance)
        #expect(abs(result.volumeWithWaste - 4.4) < tolerance)
        #expect(result.estimatedCost == nil)
    }
}
