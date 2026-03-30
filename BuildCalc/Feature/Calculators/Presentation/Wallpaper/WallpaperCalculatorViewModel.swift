import Foundation
import Combine

final class WallpaperCalculatorViewModel: ObservableObject {
    // MARK: - Dependencies
    private let saveRecordUseCase: SaveCalculationHistoryRecordUseCase
    private let useCase: WallpaperCalculationUseCase
    
    // MARK: - Properties
    @Published var wallWidth: String = ""
    @Published var wallHeight: String = ""
    @Published var wallCount: String = ""
    @Published var rollCoverage: String = ""
    @Published var wastePercent: String = ""
    @Published var pricePerRoll: String = ""
    
    @Published private(set) var result: WallpaperCalculatorResult?
    @Published private(set) var canCalculate: Bool = false
    @Published private(set) var canSave: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        saveRecordUseCase: SaveCalculationHistoryRecordUseCase,
        useCase: WallpaperCalculationUseCase
    ) {
        self.saveRecordUseCase = saveRecordUseCase
        self.useCase = useCase
        bind()
    }
    
    // MARK: - Methods
    func calculate() {
        guard let input = makeInput() else { return }
        
        result = useCase.execute(input: input)
    }
    
    func save() {
        guard
            let input = makeInput(),
            let result
        else {
            return
        }
        
        saveRecordUseCase.execute(CalculationRecord(input: input, result: result))
    }
    
    func formattedResultValue(
        for value: Double?,
        unit: String? = nil,
        maximumFractionDigits: Int = 2,
        currency: Bool = false
    ) -> String {
        CalculatorFormatting.formatValue(
            value,
            unit: unit,
            maximumFractionDigits: maximumFractionDigits,
            currency: currency
        )
    }
    
    // MARK: - Private Methods
    private func bind() {
        let fieldsPublisher = Publishers.CombineLatest(
            Publishers.CombineLatest3($wallWidth, $wallHeight, $wallCount),
            Publishers.CombineLatest3($rollCoverage, $wastePercent, $pricePerRoll)
        )
        .map { firstGroup, secondGroup in
            [
                firstGroup.0,
                firstGroup.1,
                firstGroup.2,
                secondGroup.0,
                secondGroup.1,
                secondGroup.2
            ]
        }
        .share()
        
        fieldsPublisher
            .map { values in
                values.allSatisfy { value in
                    guard let number = CalculatorFormatting.double(from: value) else { return false }
                    
                    return number > 0
                }
            }
            .receive(on: DispatchQueue.main)
            .assign(to: &$canCalculate)
        
        fieldsPublisher
            .dropFirst()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.result = nil
            }
            .store(in: &cancellables)
        
        $result
            .map { $0 != nil }
            .receive(on: DispatchQueue.main)
            .assign(to: &$canSave)
    }
    
    private func makeInput() -> WallpaperCalculatorInput? {
        guard
            let wallWidth = CalculatorFormatting.double(from: wallWidth),
            let wallHeight = CalculatorFormatting.double(from: wallHeight),
            let wallCount = CalculatorFormatting.double(from: wallCount),
            let rollCoverage = CalculatorFormatting.double(from: rollCoverage),
            let wastePercent = CalculatorFormatting.double(from: wastePercent),
            let pricePerRoll = CalculatorFormatting.double(from: pricePerRoll)
        else {
            return nil
        }
        
        return WallpaperCalculatorInput(
            wallWidth: wallWidth,
            wallHeight: wallHeight,
            wallCount: wallCount,
            rollCoverage: rollCoverage,
            wastePercent: wastePercent,
            pricePerRoll: pricePerRoll
        )
    }
}
