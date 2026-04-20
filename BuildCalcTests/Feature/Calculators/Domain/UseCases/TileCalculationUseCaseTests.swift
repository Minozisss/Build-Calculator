import Testing
@testable import BuildCalc

struct TileCalculationUseCaseTests {
    private let tolerance = 0.001
    
    @Test func calculatesTileCountAndCost() async throws {
        let useCase = TileCalculationUseCase()
        let input = TileCalculatorInput(
            surfaceWidth: 4,
            surfaceHeight: 3,
            tileWidth: 0.5,
            tileHeight: 0.5,
            wastePercent: 10,
            pricePerSquareMeter: 20,
            pricePerBox: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.surfaceArea - 12) < tolerance)
        #expect(abs(result.areaWithWaste - 13.2) < tolerance)
        #expect(abs(result.tileCount - 53) < tolerance)
        
        guard let estimatedCost = result.estimatedCost else {
            Issue.record("Expected estimatedCost to be non-nil")
            return
        }
        
        #expect(abs(estimatedCost - 264) < tolerance)
    }
    
    @Test func returnsNilEstimatedCostWhenPriceIsMissing() async throws {
        let useCase = TileCalculationUseCase()
        let input = TileCalculatorInput(
            surfaceWidth: 4,
            surfaceHeight: 3,
            tileWidth: 0.5,
            tileHeight: 0.5,
            wastePercent: 10,
            pricePerSquareMeter: nil,
            pricePerBox: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.surfaceArea - 12) < tolerance)
        #expect(abs(result.areaWithWaste - 13.2) < tolerance)
        #expect(abs(result.tileCount - 53) < tolerance)
        #expect(result.estimatedCost == nil)
    }
}
