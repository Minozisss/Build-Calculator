import Testing
@testable import BuildCalc

struct PaintCalculationUseCaseTests {
    private let tolerance = 0.001
    
    @Test func calculatesPaintVolumeAndCost() async throws {
        let useCase = PaintCalculationUseCase()
        let input = PaintCalculatorInput(
            area: 50,
            wallWidth: 5,
            wallHeight: 3,
            coats: 2,
            coveragePerLiter: 10,
            wastePercent: 10,
            pricePerLiter: 20
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.totalArea - 50) < tolerance)
        #expect(abs(result.paintVolume - 10) < tolerance)
        #expect(abs(result.paintVolumeWithWaste - 11) < tolerance)
        
        guard let estimatedCost = result.estimatedCost else {
            Issue.record("Expected estimatedCost to be non-nil")
            return
        }
        
        #expect(abs(estimatedCost - 220) < tolerance)
    }
    
    @Test func returnsNilEstimatedCostWhenPriceIsMissing() async throws {
        let useCase = PaintCalculationUseCase()
        let input = PaintCalculatorInput(
            area: 50,
            wallWidth: 5,
            wallHeight: 3,
            coats: 2,
            coveragePerLiter: 10,
            wastePercent: 10,
            pricePerLiter: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.totalArea - 50) < tolerance)
        #expect(abs(result.paintVolume - 10) < tolerance)
        #expect(abs(result.paintVolumeWithWaste - 11) < tolerance)
        #expect(result.estimatedCost == nil)
    }
}
