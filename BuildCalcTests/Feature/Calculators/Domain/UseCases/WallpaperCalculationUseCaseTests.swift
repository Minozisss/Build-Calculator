import Testing
@testable import BuildCalc

struct WallpaperCalculationUseCaseTests {
    private let tolerance = 0.001
    
    @Test func calculatesRollCountAndCost() async throws {
        let useCase = WallpaperCalculationUseCase()
        let input = WallpaperCalculatorInput(
            wallWidth: 4,
            wallHeight: 2.5,
            wallCount: 4,
            rollCoverage: 5,
            wastePercent: 10,
            pricePerRoll: 15
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.totalWallArea - 40) < tolerance)
        #expect(abs(result.areaWithWaste - 44) < tolerance)
        #expect(abs(result.rollCount - 9) < tolerance)
        
        guard let estimatedCost = result.estimatedCost else {
            Issue.record("Expected estimatedCost to be non-nil")
            return
        }
        
        #expect(abs(estimatedCost - 135) < tolerance)
    }
    
    @Test func returnsNilEstimatedCostWhenPriceIsMissing() async throws {
        let useCase = WallpaperCalculationUseCase()
        let input = WallpaperCalculatorInput(
            wallWidth: 4,
            wallHeight: 2.5,
            wallCount: 4,
            rollCoverage: 5,
            wastePercent: 10,
            pricePerRoll: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.totalWallArea - 40) < tolerance)
        #expect(abs(result.areaWithWaste - 44) < tolerance)
        #expect(abs(result.rollCount - 9) < tolerance)
        #expect(result.estimatedCost == nil)
    }
}
