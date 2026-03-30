import SwiftUI

struct TileCalculatorScreen: View {
    // MARK: - Types
    private enum Field: Hashable {
        case surfaceWidth
        case surfaceHeight
        case tileWidth
        case tileHeight
        case wastePercent
        case pricePerSquareMeter
        case pricePerBox
    }
    
    // MARK: - Properties
    @ObservedObject var viewModel: TileCalculatorViewModel
    let onClose: () -> Void
    
    @FocusState private var focusedField: Field?
    
    // MARK: - Body
    var body: some View {
        CalculatorScreenContainer(
            title: "TILE\nCALCULATOR",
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
                        CalculatorInputRow(title: "SURFACEHEIGHT", text: $viewModel.surfaceHeight)
                            .focused($focusedField, equals: .surfaceHeight)
                        CalculatorInputRow(title: "TILEWIDTH", text: $viewModel.tileWidth)
                            .focused($focusedField, equals: .tileWidth)
                        CalculatorInputRow(title: "TILEHEIGHT", text: $viewModel.tileHeight)
                            .focused($focusedField, equals: .tileHeight)
                        CalculatorInputRow(title: "WASTEPERCENT", text: $viewModel.wastePercent)
                            .focused($focusedField, equals: .wastePercent)
                        CalculatorInputRow(title: "PRICEPERSQM", text: $viewModel.pricePerSquareMeter)
                            .focused($focusedField, equals: .pricePerSquareMeter)
                        CalculatorInputRow(title: "PRICEPERBOX", text: $viewModel.pricePerBox)
                            .focused($focusedField, equals: .pricePerBox)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("RESULT")
                            .bungeeFont(22)
                            .foregroundStyle(.appYellow)
                        
                        CalculatorResultRow(
                            title: "SURFACE AREA",
                            value: viewModel.formattedResultValue(for: viewModel.result?.surfaceArea, unit: "M²")
                        )
                        CalculatorResultRow(
                            title: "TILE COUNT",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.tileCount,
                                unit: "PCS",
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
    TileCalculatorScreen(
        viewModel: .init(
            saveRecordUseCase: .init(repository: InMemoryCalculationHistoryRepositoryImpl()),
            useCase: TileCalculationUseCase()
        ),
        onClose: {}
    )
}
#endif
