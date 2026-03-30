import Foundation
import Combine

struct ObserveCalculationHistoryUseCase {
    // MARK: - Dependencies
    private let repository: any CalculationHistoryRepository
    
    // MARK: - Init
    init(repository: any CalculationHistoryRepository) {
        self.repository = repository
    }
    
    // MARK: - Methods
    func execute() -> AnyPublisher<[CalculationRecord], Never> {
        repository.recordsPublisher
    }
}
