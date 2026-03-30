import SwiftUI

struct ConcreteCalculatorScreen: View {
    // MARK: - Types
    private enum Field: Hashable {
        case surfaceWidth
        case surfaceLength
        case thickness
        case wastePercent
        case pricePerCubicMeter
    }
    
    // MARK: - Properties
    @ObservedObject var viewModel: ConcreteCalculatorViewModel
    let onClose: () -> Void
    
    @FocusState private var focusedField: Field?
    
    // MARK: - Body
    var body: some View {
        CalculatorScreenContainer(
            title: "CONCRETE\nCALCULATOR",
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
                        CalculatorInputRow(title: "SURFACEWIDTH", text: $viewModel.surfaceWidth)
                            .focused($focusedField, equals: .surfaceWidth)
                        CalculatorInputRow(title: "SURFACELENGTH", text: $viewModel.surfaceLength)
                            .focused($focusedField, equals: .surfaceLength)
                        CalculatorInputRow(title: "THICKNESS", text: $viewModel.thickness)
                            .focused($focusedField, equals: .thickness)
                        CalculatorInputRow(title: "WASTEPERCENT", text: $viewModel.wastePercent)
                            .focused($focusedField, equals: .wastePercent)
                        CalculatorInputRow(title: "PRICEPERCUBICM", text: $viewModel.pricePerCubicMeter)
                            .focused($focusedField, equals: .pricePerCubicMeter)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("RESULT")
                            .bungeeFont(22)
                            .foregroundStyle(.appYellow)
                        
                        CalculatorResultRow(
                            title: "VOLUME",
                            value: viewModel.formattedResultValue(for: viewModel.result?.volume, unit: "M³")
                        )
                        CalculatorResultRow(
                            title: "VOLUMEWITHWASTE",
                            value: viewModel.formattedResultValue(for: viewModel.result?.volumeWithWaste, unit: "M³")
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
    ConcreteCalculatorScreen(
        viewModel: .init(
            saveRecordUseCase: .init(repository: InMemoryCalculationHistoryRepositoryImpl()),
            useCase: ConcreteCalculationUseCase()
        ),
        onClose: {}
    )
}
#endif
