import SwiftUI

struct CalculatorInputRow: View {
    // MARK: - Properties
    let title: String
    @Binding var text: String
    
    // MARK: - Body
    var body: some View {
        HStack(spacing: 12) {
            Text(title)
                .bungeeFont(15)
                .foregroundStyle(.appWhite)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            
            Spacer(minLength: 0)
            
            TextField("", text: $text)
                .keyboardType(.decimalPad)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .multilineTextAlignment(.trailing)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.appWhite)
                .padding(.horizontal, 12)
                .frame(width: 118, height: 34)
                .background {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(red: 0.30, green: 0.49, blue: 0.73))
                }
                .onChange(of: text) { _, newValue in
                    let sanitizedValue = sanitize(newValue)
                    
                    if sanitizedValue != newValue {
                        text = sanitizedValue
                    }
                }
        }
    }
    
    // MARK: - Private Methods
    private func sanitize(_ value: String) -> String {
        let normalizedValue = value.replacingOccurrences(of: ",", with: ".")
        let allowedCharacters = Set("0123456789.")
        let filteredValue = normalizedValue.filter { allowedCharacters.contains($0) }
        
        var result: String = ""
        var hasDecimalSeparator: Bool = false
        
        for character in filteredValue {
            if character == "." {
                guard !hasDecimalSeparator else { continue }
                hasDecimalSeparator = true
            }
            
            result.append(character)
        }
        
        if result == "." {
            return ""
        }
        
        return result
    }
}
