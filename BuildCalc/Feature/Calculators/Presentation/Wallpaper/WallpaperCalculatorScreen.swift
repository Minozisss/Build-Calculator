import SwiftUI

struct WallpaperCalculatorScreen: View {
    // MARK: - Types
    private enum Field: Hashable {
        case wallWidth
        case wallHeight
        case wallCount
        case rollCoverage
        case wastePercent
        case pricePerRoll
    }
    
    // MARK: - Properties
    @ObservedObject var viewModel: WallpaperCalculatorViewModel
    let onClose: () -> Void
    
    @FocusState private var focusedField: Field?
    
    // MARK: - Body
    var body: some View {
        CalculatorScreenContainer(
            title: "WALLPAPER\nCALCULATOR",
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
                        CalculatorInputRow(title: "WALLWIDTH", text: $viewModel.wallWidth)
                            .focused($focusedField, equals: .wallWidth)
                        CalculatorInputRow(title: "WALLHEIGHT", text: $viewModel.wallHeight)
                            .focused($focusedField, equals: .wallHeight)
                        CalculatorInputRow(title: "WALLCOUNT", text: $viewModel.wallCount)
                            .focused($focusedField, equals: .wallCount)
                        CalculatorInputRow(title: "ROLLCOVERAGE", text: $viewModel.rollCoverage)
                            .focused($focusedField, equals: .rollCoverage)
                        CalculatorInputRow(title: "WASTEPERCENT", text: $viewModel.wastePercent)
                            .focused($focusedField, equals: .wastePercent)
                        CalculatorInputRow(title: "PRICEPERROLL", text: $viewModel.pricePerRoll)
                            .focused($focusedField, equals: .pricePerRoll)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("RESULT")
                            .bungeeFont(22)
                            .foregroundStyle(.appYellow)
                        
                        CalculatorResultRow(
                            title: "TOTALWALLAREA",
                            value: viewModel.formattedResultValue(for: viewModel.result?.totalWallArea, unit: "M²")
                        )
                        CalculatorResultRow(
                            title: "ROLLCOUNT",
                            value: viewModel.formattedResultValue(
                                for: viewModel.result?.rollCount,
                                unit: "ROLLS",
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
    WallpaperCalculatorScreen(
        viewModel: .init(
            saveRecordUseCase: .init(repository: InMemoryCalculationHistoryRepositoryImpl()),
            useCase: WallpaperCalculationUseCase()
        ),
        onClose: {}
    )
}
#endif
