import Foundation

struct HistoryUseCases {
    let observeRecords: ObserveCalculationHistoryUseCase
    let fetchRecords: FetchCalculationHistoryUseCase
    let saveRecord: SaveCalculationHistoryRecordUseCase
    let deleteRecord: DeleteCalculationHistoryRecordUseCase
    
    init(repository: any CalculationHistoryRepository) {
        self.observeRecords = ObserveCalculationHistoryUseCase(repository: repository)
        self.fetchRecords = FetchCalculationHistoryUseCase(repository: repository)
        self.saveRecord = SaveCalculationHistoryRecordUseCase(repository: repository)
        self.deleteRecord = DeleteCalculationHistoryRecordUseCase(repository: repository)
    }
}
