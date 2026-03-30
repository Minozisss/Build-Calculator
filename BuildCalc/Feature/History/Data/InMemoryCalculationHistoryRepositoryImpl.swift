import Foundation
import Combine

final class InMemoryCalculationHistoryRepositoryImpl: CalculationHistoryRepository {
    // MARK: - Properties
    @Published private var records: [CalculationRecord]
    
    var recordsPublisher: AnyPublisher<[CalculationRecord], Never> {
        $records.eraseToAnyPublisher()
    }
    
    // MARK: - Init
    init(records: [CalculationRecord] = []) {
        self.records = records
    }
    
    // MARK: - Methods
    func fetchRecords() -> [CalculationRecord] {
        records.sorted { $0.createdAt > $1.createdAt }
    }
    
    func save(_ record: CalculationRecord) {
        records.insert(record, at: 0)
    }
    
    func delete(_ record: CalculationRecord) {
        records.removeAll { $0.id == record.id }
    }
    
    func clear() {
        records.removeAll()
    }
}
