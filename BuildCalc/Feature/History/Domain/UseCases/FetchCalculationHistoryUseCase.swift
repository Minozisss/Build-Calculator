import Foundation

struct FetchCalculationHistoryUseCase {
    // MARK: - Dependencies
    private let repository: any CalculationHistoryRepository
    
    // MARK: - Init
    init(repository: any CalculationHistoryRepository) {
        self.repository = repository
    }
    
    // MARK: - Methods
    func execute() -> [CalculationRecord] {
        repository.fetchRecords()
    }
}
