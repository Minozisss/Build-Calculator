import Foundation
import Combine

final class CustomTabViewModel: ObservableObject {
    // MARK: - Properties
    @Published var selectedTab: TabItem
    
    // MARK: - Init
    init(selectedTab: TabItem) {
        self.selectedTab = selectedTab
    }
    
    // MARK: - Methods
    func selectTab(_ tab: TabItem) {
        selectedTab = tab
    }
}
