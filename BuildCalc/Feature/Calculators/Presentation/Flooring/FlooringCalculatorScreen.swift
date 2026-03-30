import SwiftUI

struct FlooringCalculatorScreen: View {
    // MARK: - Types
    private enum Field: Hashable {
        case roomWidth
        case roomLength
        case packageCoverage
        case wastePercent
        case pricePerPackage
    }
    
    // MARK: - Properties
    @ObservedObject var viewModel: FlooringCalculatorViewModel
    let onClose: () -> Void
    
    @FocusState private var focusedField: Field?
    
    // MARK: - Body
    var body: some View {
        CalculatorScreenContainer(
            title: "FLOORING\nCALCULATOR",
            onClose: {
                focusedField = nil
                onClose()
            },
            onBackgroundTap: {
                focusedField = nil
            }
        ) {
            VStack(spacing: 20) {
                VStack(spacing: 18) {
                    VStack(spacing: 12) {
                        CalculatorInputRow(title: "ROOMWIDTH", text: $viewModel.roomWidth)
                            .focused($focusedField, equals: .roomWidth)
                        CalculatorInputRow(title: "ROOMLENGTH", text: $viewModel.roomLength)
                            .focused($focusedField, equals: .roomLength)
                        CalculatorInputRow(title: "PACKAGECOVERAGE", text: $viewModel.packageCoverage)
                            .focused($focusedField, equals: .packageCoverage)
                        CalculatorInputRow(title: "WASTEPERCENT", text: $viewModel.wastePercent)
                            .focused($focusedField, equals: .wastePercent)
                        CalculatorInputRow(title: "PRICEPERPACKAGE", text: $viewModel.pricePerPackage)
                            .focused($focusedField, equals: .pricePerPackage)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("RESULT")
                            .bungeeFont(22)
                            .foregroundStyle(.appYellow)
                        
                        CalculatorResultRow(
                            title: "FLOOR AREA",
                            value: viewModel.formattedResultValue(for: viewModel.result?.floorArea, unit: "M²")
                        )
                        CalculatorResultRow(
                            title: "PACKAGECOUNT",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.packageCount,
                                unit: "PKG",
                                maximumFractionDigits: 0
                            )
                        )
                        CalculatorResultRow(
                            title: "AREAWITHWASTE",
                            value: viewModel.formattedResultValue(for: viewModel.result?.areaWithWaste, unit: "M²")
                        )
                        CalculatorResultRow(
                            title: "ESTCOST",
                            value: viewModel.formattedResultValue(for: viewModel.result?.estimatedCost, currency: true)
                        )
                    }
                    
                    HStack(spacing: 14) {
                        CalculatorActionButton(title: "CALCULATE", isEnabled: viewModel.canCalculate) {
                            focusedField = nil
                            viewModel.calculate()
                        }
                        CalculatorActionButton(title: "SAVE", isEnabled: viewModel.canSave) {
                            focusedField = nil
                            viewModel.save()
                        }
                    }
                }
            }
        }
    }
}

#if DEBUG
#Preview {
    FlooringCalculatorScreen(
        viewModel: .init(
            saveRecordUseCase: .init(repository: InMemoryCalculationHistoryRepositoryImpl()),
            useCase: FlooringCalculationUseCase()
        ),
        onClose: {}
    )
}
#endif
