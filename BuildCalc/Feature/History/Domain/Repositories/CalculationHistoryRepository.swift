import Foundation
import Combine

protocol CalculationHistoryRepository: AnyObject {
    var recordsPublisher: AnyPublisher<[CalculationRecord], Never> { get }
    
    func fetchRecords() -> [CalculationRecord]
    func save(_ record: CalculationRecord)
    func delete(_ record: CalculationRecord)
    func clear()
}
