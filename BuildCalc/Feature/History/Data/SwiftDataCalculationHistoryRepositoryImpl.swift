import Foundation
import Combine
import SwiftData

final class SwiftDataCalculationHistoryRepositoryImpl: CalculationHistoryRepository {
    // MARK: - Properties
    @Published private var records: [CalculationRecord] = []
    
    private let modelContext: ModelContext
    
    var recordsPublisher: AnyPublisher<[CalculationRecord], Never> {
        $records.eraseToAnyPublisher()
    }
    
    // MARK: - Init
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
        refreshRecords()
    }
    
    // MARK: - Methods
    func fetchRecords() -> [CalculationRecord] {
        refreshRecords()
        return records
    }
    
    func save(_ record: CalculationRecord) {
        let recordDTO = CalculationRecordDTO(record: record)
        modelContext.insert(recordDTO)
        persistAndRefresh()
    }
    
    func delete(_ record: CalculationRecord) {
        do {
            let recordID = record.id
            let descriptor = FetchDescriptor<CalculationRecordDTO>(
                predicate: #Predicate { $0.id == recordID }
            )
            let recordDTO = try modelContext.fetch(descriptor).first
            
            if let recordDTO {
                modelContext.delete(recordDTO)
                persistAndRefresh()
            }
        } catch {
            refreshRecords()
        }
    }
    
    func clear() {
        do {
            try modelContext.delete(model: CalculationRecordDTO.self)
            try modelContext.save()
            records = []
        } catch {
            refreshRecords()
        }
    }
    
    // MARK: - Private Methods
    private func persistAndRefresh() {
        do {
            try modelContext.save()
            refreshRecords()
        } catch {
            modelContext.rollback()
            refreshRecords()
        }
    }
    
    private func refreshRecords() {
        do {
            let descriptor = FetchDescriptor<CalculationRecordDTO>(
                sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
            )
            records = try modelContext.fetch(descriptor).map(\.domainModel)
        } catch {
            records = []
        }
    }
}
