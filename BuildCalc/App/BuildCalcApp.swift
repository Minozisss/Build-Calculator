import SwiftUI
import SwiftData

// MARK: - App
@main
struct BuildCalcApp: App {
    // MARK: Properties
    private let dependencyContainer: BuildCalcDependencyContainer
    
    // MARK: Init
    init() {
        do {
            self.dependencyContainer = try BuildCalcDependencyContainer()
        } catch {
            fatalError("Failed to create dependency container: \(error.localizedDescription)")
        }
    }
    
    // MARK: Body
    var body: some Scene {
        WindowGroup {
            ContentView(dependencyContainer: dependencyContainer)
        }
        .modelContainer(dependencyContainer.modelContainer)
    }
}

// MARK: - ContentView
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

// MARK: - Preview
#if DEBUG
#Preview {
    ContentView(dependencyContainer: BuildCalcDependencyContainer.preview())
}
#endif
