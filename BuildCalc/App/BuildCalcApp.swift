import SwiftUI
import SwiftData

@main
struct BuildCalcApp: App {
    // MARK: - Properties
    private let dependencyContainer: BuildCalcDependencyContainer
    
    // MARK: - Init
    init() {
        do {
            self.dependencyContainer = try BuildCalcDependencyContainer()
        } catch {
            fatalError("Failed to create dependency container: \(error.localizedDescription)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(dependencyContainer: dependencyContainer)
        }
        .modelContainer(dependencyContainer.modelContainer)
    }
}

struct ContentView: View {
    let dependencyContainer: BuildCalcDependencyContainer
    
    var body: some View {
        CustomTabView(
            viewModel: dependencyContainer.customTabViewModel,
            historyUseCases: dependencyContainer.historyUseCases,
            calculatorUseCases: dependencyContainer.calculatorUseCases,
            calculatorsViewModel: dependencyContainer.calculatorsViewModel,
            historyViewModel: dependencyContainer.historyViewModel,
            settingsViewModel: dependencyContainer.settingsViewModel
        )
    }
}

#if DEBUG
#Preview {
    ContentView(dependencyContainer: BuildCalcDependencyContainer.preview())
}
#endif
