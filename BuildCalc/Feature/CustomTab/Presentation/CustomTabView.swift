import SwiftUI

struct CustomTabView: View {
    // MARK: - Properties
    @ObservedObject var viewModel: CustomTabViewModel
    let historyUseCases: HistoryUseCases
    let calculatorUseCases: CalculatorUseCases
    let calculatorsViewModel: CalculatorsViewModel
    let historyViewModel: HistoryViewModel
    let settingsViewModel: SettingsViewModel
    
    // MARK: - Init
    init(
        viewModel: CustomTabViewModel,
        historyUseCases: HistoryUseCases,
        calculatorUseCases: CalculatorUseCases,
        calculatorsViewModel: CalculatorsViewModel,
        historyViewModel: HistoryViewModel,
        settingsViewModel: SettingsViewModel
    ) {
        self.viewModel = viewModel
        self.historyUseCases = historyUseCases
        self.calculatorUseCases = calculatorUseCases
        self.calculatorsViewModel = calculatorsViewModel
        self.historyViewModel = historyViewModel
        self.settingsViewModel = settingsViewModel
        
        UITabBar.appearance().isHidden = true
    }
    
    // MARK: - Body
    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $viewModel.selectedTab) {
                ForEach(TabItem.allCases) { tab in
                    tab.view(
                        historyUseCases: historyUseCases,
                        calculatorUseCases: calculatorUseCases,
                        calculatorsViewModel: calculatorsViewModel,
                        historyViewModel: historyViewModel,
                        settingsViewModel: settingsViewModel
                    )
                        .tag(tab)
                }
            }
            
            HStack(spacing: 0) {
                ForEach(TabItem.allCases) { tab in
                    HStack(spacing: 0) {
                        Spacer()
                        
                        Button {
                            viewModel.selectTab(tab)
                        } label: {
                            Image(tab.icon)
                                .renderingMode(.template)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40, height: 40)
                                .foregroundStyle(
                                    viewModel.selectedTab == tab
                                        ? AnyShapeStyle(Color.appWhite)
                                        : AnyShapeStyle(
                                            Color.appInactiveTab.shadow(
                                                ShadowStyle.inner(
                                                    color: Color.black.opacity(0.35),
                                                    radius: 2,
                                                    x: 0,
                                                    y: 1
                                                )
                                            )
                                        )
                                )
                        }
                        
                        Spacer()
                    }
                }
            }
            .padding(.top, 10)
            .padding(.bottom, 20)
            .frame(height: 80)
            .background {
                Rectangle()
                    .fill(.tabBarBackground)
                    .overlay(alignment: .top) {
                        Rectangle()
                            .fill(.appBlue.opacity(0.5))
                            .frame(height: 6)
                    }
            }
        }
        .ignoresSafeArea()
        .ignoresSafeArea(.keyboard)
    }
}

#if DEBUG
#Preview {
    CustomTabView(
        viewModel: CustomTabViewModel(selectedTab: .calculator),
        historyUseCases: HistoryUseCases(repository: InMemoryCalculationHistoryRepositoryImpl()),
        calculatorUseCases: CalculatorUseCases(),
        calculatorsViewModel: CalculatorsViewModel(),
        historyViewModel: HistoryViewModel(
            useCases: HistoryUseCases(repository: InMemoryCalculationHistoryRepositoryImpl()),
            dateFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy"
                return formatter
            }(),
            dateTimeFormatter: {
                let formatter = DateFormatter()
                formatter.dateFormat = "dd MMM yyyy, HH:mm"
                return formatter
            }()
        ),
        settingsViewModel: SettingsViewModel(factory: DocumentFactoryImpl())
    )
}
#endif
