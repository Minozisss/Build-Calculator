import Testing
@testable import BuildCalc

struct FlooringCalculationUseCaseTests {
    private let tolerance = 0.001
    
    @Test func calculatesPackageCountAndCost() async throws {
        let useCase = FlooringCalculationUseCase()
        let input = FlooringCalculatorInput(
            roomWidth: 4,
            roomLength: 5,
            packageCoverage: 2.5,
            wastePercent: 10,
            pricePerPackage: 30
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.floorArea - 20) < tolerance)
        #expect(abs(result.areaWithWaste - 22) < tolerance)
        #expect(abs(result.packageCount - 9) < tolerance)
        
        guard let estimatedCost = result.estimatedCost else {
            Issue.record("Expected estimatedCost to be non-nil")
            return
        }
        
        #expect(abs(estimatedCost - 270) < tolerance)
    }
    
    @Test func returnsNilEstimatedCostWhenPriceIsMissing() async throws {
        let useCase = FlooringCalculationUseCase()
        let input = FlooringCalculatorInput(
            roomWidth: 4,
            roomLength: 5,
            packageCoverage: 2.5,
            wastePercent: 10,
            pricePerPackage: nil
        )
        
        let result = useCase.execute(input: input)
        
        #expect(abs(result.floorArea - 20) < tolerance)
        #expect(abs(result.areaWithWaste - 22) < tolerance)
        #expect(abs(result.packageCount - 9) < tolerance)
        #expect(result.estimatedCost == nil)
    }
}
