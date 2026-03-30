import Foundation

struct SaveCalculationHistoryRecordUseCase {
    // MARK: - Dependencies
    private let repository: any CalculationHistoryRepository
    
    // MARK: - Init
    init(repository: any CalculationHistoryRepository) {
        self.repository = repository
    }
    
    // MARK: - Methods
    func execute(_ record: CalculationRecord) {
        repository.save(record)
    }
}
