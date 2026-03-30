import Foundation
import SwiftUI

enum TabItem: String, Identifiable, CaseIterable {
    case calculator, history, setting
    
    var id: String { rawValue }
    
    @ViewBuilder
    func view(
        historyUseCases: HistoryUseCases,
        calculatorUseCases: CalculatorUseCases,
        calculatorsViewModel: CalculatorsViewModel,
        historyViewModel: HistoryViewModel,
        settingsViewModel: SettingsViewModel
    ) -> some View {
        switch self {
        case .calculator:
            CalculatorsScreen(
                viewModel: calculatorsViewModel,
                historyUseCases: historyUseCases,
                calculatorUseCases: calculatorUseCases
            )
        case .history:
            HistoryScreen(viewModel: historyViewModel)
        case .setting:
            SettingsScreen(viewModel: settingsViewModel)
        }
    }
}

extension TabItem {
    var icon: ImageResource {
        switch self {
        case .calculator: .Tab.calculator
        case .history: .Tab.history
        case .setting: .Tab.setting
        }
    }
}
