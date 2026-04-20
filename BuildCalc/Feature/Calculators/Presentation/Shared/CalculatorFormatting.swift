import Foundation

enum CalculatorFormatting {
    static func double(from string: String) -> Double? {
        let normalized = string
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ",", with: ".")
        
        return Double(normalized)
    }
    
    static func formatValue(
        _ value: Double?,
        unit: String? = nil,
        maximumFractionDigits: Int = 2,
        currency: Bool = false
    ) -> String {
        guard let value else { return "-" }
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = maximumFractionDigits
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        let formattedValue = formatter.string(from: NSNumber(value: value)) ?? "-"
        
        if currency {
            return "\(formattedValue)$"
        }
        
        guard let unit else { return formattedValue }
        
        return "\(formattedValue) \(unit)"
    }
}
