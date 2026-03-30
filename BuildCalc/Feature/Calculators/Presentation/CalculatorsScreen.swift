import SwiftUI

struct CalculatorsScreen: View {
    // MARK: - Properties
    @ObservedObject var viewModel: CalculatorsViewModel
    let historyUseCases: HistoryUseCases
    let calculatorUseCases: CalculatorUseCases
    
    // MARK: - Body
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                Image(.Shared.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 138, height: 112)
                    .padding(.top, 12)
                
                VStack(spacing: 14) {
                    ForEach(viewModel.calculators) { calculator in
                        CalculatorCardView(calculator: calculator) {
                            viewModel.selectCalculator(calculator)
                        }
                    }
                }
                .padding(12)
                .frame(maxWidth: .infinity)
                .background {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.white.opacity(0.78))
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(.white.opacity(0.95), lineWidth: 4)
                        }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 110)
            }
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image(.Background.main)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .fullScreenCover(item: $viewModel.selectedCalculator) { calculator in
            switch calculator {
            case .paint:
                PaintCalculatorScreen(
                    viewModel: PaintCalculatorViewModel(
                        saveRecordUseCase: historyUseCases.saveRecord,
                        useCase: calculatorUseCases.paint
                    ),
                    onClose: viewModel.closeCalculator
                )
            case .tile:
                TileCalculatorScreen(
                    viewModel: TileCalculatorViewModel(
                        saveRecordUseCase: historyUseCases.saveRecord,
                        useCase: calculatorUseCases.tile
                    ),
                    onClose: viewModel.closeCalculator
                )
            case .flooring:
                FlooringCalculatorScreen(
                    viewModel: FlooringCalculatorViewModel(
                        saveRecordUseCase: historyUseCases.saveRecord,
                        useCase: calculatorUseCases.flooring
                    ),
                    onClose: viewModel.closeCalculator
                )
            case .wallpaper:
                WallpaperCalculatorScreen(
                    viewModel: WallpaperCalculatorViewModel(
                        saveRecordUseCase: historyUseCases.saveRecord,
                        useCase: calculatorUseCases.wallpaper
                    ),
                    onClose: viewModel.closeCalculator
                )
            case .concrete:
                ConcreteCalculatorScreen(
                    viewModel: ConcreteCalculatorViewModel(
                        saveRecordUseCase: historyUseCases.saveRecord,
                        useCase: calculatorUseCases.concrete
                    ),
                    onClose: viewModel.closeCalculator
                )
            }
        }
    }
}

#if DEBUG
#Preview {
    CalculatorsScreen(
        viewModel: .init(),
        historyUseCases: HistoryUseCases(repository: InMemoryCalculationHistoryRepositoryImpl()),
        calculatorUseCases: CalculatorUseCases()
    )
}
#endif
