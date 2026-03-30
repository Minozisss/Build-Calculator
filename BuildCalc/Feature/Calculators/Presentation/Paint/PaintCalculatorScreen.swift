import SwiftUI

struct PaintCalculatorScreen: View {
    // MARK: - Types
    private enum Field: Hashable {
        case area
        case wallWidth
        case wallHeight
        case coats
        case coveragePerLiter
        case wastePercent
        case pricePerLiter
    }
    
    // MARK: - Properties
    @ObservedObject var viewModel: PaintCalculatorViewModel
    let onClose: () -> Void
    
    @FocusState private var focusedField: Field?
    
    // MARK: - Body
    var body: some View {
        CalculatorScreenContainer(
            title: "PAINT\nCALCULATOR",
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
                        CalculatorInputRow(title: "AREA", text: $viewModel.area)
                            .focused($focusedField, equals: .area)
                        
                        CalculatorInputRow(title: "WALLWIDTH", text: $viewModel.wallWidth)
                            .focused($focusedField, equals: .wallWidth)
                        
                        CalculatorInputRow(title: "WALLHEIGHT", text: $viewModel.wallHeight)
                            .focused($focusedField, equals: .wallHeight)
                        
                        CalculatorInputRow(title: "COATS", text: $viewModel.coats)
                            .focused($focusedField, equals: .coats)
                        
                        CalculatorInputRow(title: "COVERAGEPERLITER", text: $viewModel.coveragePerLiter)
                            .focused($focusedField, equals: .coveragePerLiter)
                        
                        CalculatorInputRow(title: "WASTEPERCENT", text: $viewModel.wastePercent)
                            .focused($focusedField, equals: .wastePercent)
                        
                        CalculatorInputRow(title: "PRICEPERLITER", text: $viewModel.pricePerLiter)
                            .focused($focusedField, equals: .pricePerLiter)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("RESULT")
                            .bungeeFont(22)
                            .foregroundStyle(.appYellow)
                        
                        CalculatorResultRow(
                            title: "TOTAL AREA",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.totalArea,
                                unit: "M²"
                            )
                        )
                        
                        CalculatorResultRow(
                            title: "NEEDEDVOLUME",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.paintVolume,
                                unit: "L"
                            )
                        )
                        
                        CalculatorResultRow(
                            title: "VOLUMEWITHWASTE",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.paintVolumeWithWaste,
                                unit: "L"
                            )
                        )
                        
                        CalculatorResultRow(
                            title: "ESTCOST",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.estimatedCost,
                                currency: true
                            )
                        )
                    }
                    
                    HStack(spacing: 14) {
                        CalculatorActionButton(
                            title: "CALCULATE",
                            isEnabled: viewModel.canCalculate
                        ) {
                            focusedField = nil
                            viewModel.calculate()
                        }
                        
                        CalculatorActionButton(
                            title: "SAVE",
                            isEnabled: viewModel.canSave
                        ) {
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
    PaintCalculatorScreen(
        viewModel: .init(
            saveRecordUseCase: .init(repository: InMemoryCalculationHistoryRepositoryImpl()),
            useCase: PaintCalculationUseCase()
        ),
        onClose: {}
    )
}
#endif
