import Testing
@testable import BuildCalc

struct CalculatorFormattingTests {
    
    @Test func parsesCommaSeparatedDouble() async throws {
        let value = CalculatorFormatting.double(from: "12,5")
        
        #expect(value != nil)
        #expect(abs(value! - 12.5) < 0.001)
    }
    
    @Test func formatsValueWithUnit() async throws {
        let formatted = CalculatorFormatting.formatValue(12.5, unit: "m²")
        
        #expect(formatted == "12.5 m²")
    }
    
    @Test func formatsValueAsCurrency() async throws {
        let formatted = CalculatorFormatting.formatValue(220, currency: true)
        
        #expect(formatted == "220$")
    }
    
    @Test func returnsDashForNilValue() async throws {
        let formatted = CalculatorFormatting.formatValue(nil)
        
        #expect(formatted == "-")
    }
}
