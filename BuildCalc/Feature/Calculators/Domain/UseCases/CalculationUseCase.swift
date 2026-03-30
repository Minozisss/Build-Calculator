import Foundation

protocol CalculationUseCase {
    associatedtype Input
    associatedtype Result
    
    func execute(input: Input) -> Result
}

enum CalculationFormula {
    static func normalized(_ value: Double) -> Double {
        max(value, 0)
    }
    
    static func wasteMultiplier(for wastePercent: Double) -> Double {
        1 + normalized(wastePercent) / 100
    }
    
    static func division(_ dividend: Double, by divisor: Double) -> Double {
        guard divisor > 0 else { return 0 }
        
        return dividend / divisor
    }
    
    static func roundedUp(_ value: Double) -> Double {
        ceil(value)
    }
}
