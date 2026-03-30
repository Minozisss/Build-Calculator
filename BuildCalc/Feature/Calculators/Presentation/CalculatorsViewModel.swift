import Foundation
import Combine

final class CalculatorsViewModel: ObservableObject {
    // MARK: - Properties
    @Published var selectedCalculator: CalculatorType?
    
    let calculators: [CalculatorType]
    
    // MARK: - Init
    init(calculators: [CalculatorType] = CalculatorType.allCases) {
        self.calculators = calculators
    }
    
    // MARK: - Methods
    func selectCalculator(_ calculator: CalculatorType) {
        selectedCalculator = calculator
    }
    
    func closeCalculator() {
        selectedCalculator = nil
    }
}
