import Foundation
import SwiftData

@MainActor
final class BuildCalcDependencyContainer {
    // MARK: - Properties
    let modelContainer: ModelContainer
    let historyUseCases: HistoryUseCases
    let calculatorUseCases: CalculatorUseCases
    let customTabViewModel: CustomTabViewModel
    let calculatorsViewModel: CalculatorsViewModel
    let historyViewModel: HistoryViewModel
    let settingsViewModel: SettingsViewModel
    
    // MARK: - Init
    init() throws {
        let modelContainer = try ModelContainer(for: CalculationRecordDTO.self)
        let historyRepository = SwiftDataCalculationHistoryRepositoryImpl(
            modelContext: modelContainer.mainContext
        )
        
        self.modelContainer = modelContainer
        self.historyUseCases = HistoryUseCases(repository: historyRepository)
        self.calculatorUseCases = CalculatorUseCases()
        self.customTabViewModel = CustomTabViewModel(selectedTab: .calculator)
        self.calculatorsViewModel = CalculatorsViewModel()
        self.settingsViewModel = SettingsViewModel(factory: DocumentFactoryImpl())
        self.historyViewModel = HistoryViewModel(
            useCases: historyUseCases,
            dateFormatter: Self.makeDateFormatter(format: "dd MMM yyyy"),
            dateTimeFormatter: Self.makeDateFormatter(format: "dd MMM yyyy, HH:mm")
        )
    }
    
    // MARK: - Factory Methods
    static func preview() -> BuildCalcDependencyContainer {
        let historyRepository = InMemoryCalculationHistoryRepositoryImpl()
        
        return BuildCalcDependencyContainer(
            modelContainer: try! ModelContainer(for: CalculationRecordDTO.self),
            historyUseCases: HistoryUseCases(repository: historyRepository),
            calculatorUseCases: CalculatorUseCases(),
            customTabViewModel: CustomTabViewModel(selectedTab: .calculator),
            calculatorsViewModel: CalculatorsViewModel(),
            historyViewModel: HistoryViewModel(
                useCases: HistoryUseCases(repository: historyRepository),
                dateFormatter: makeDateFormatter(format: "dd MMM yyyy"),
                dateTimeFormatter: makeDateFormatter(format: "dd MMM yyyy, HH:mm")
            ),
            settingsViewModel: SettingsViewModel(factory: DocumentFactoryImpl())
        )
    }
    
    // MARK: - Private Init
    private init(
        modelContainer: ModelContainer,
        historyUseCases: HistoryUseCases,
        calculatorUseCases: CalculatorUseCases,
        customTabViewModel: CustomTabViewModel,
        calculatorsViewModel: CalculatorsViewModel,
        historyViewModel: HistoryViewModel,
        settingsViewModel: SettingsViewModel
    ) {
        self.modelContainer = modelContainer
        self.historyUseCases = historyUseCases
        self.calculatorUseCases = calculatorUseCases
        self.customTabViewModel = customTabViewModel
        self.calculatorsViewModel = calculatorsViewModel
        self.historyViewModel = historyViewModel
        self.settingsViewModel = settingsViewModel
    }
    
    // MARK: - Private Methods
    private static func makeDateFormatter(format: String) -> DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        
        return formatter
    }
}
