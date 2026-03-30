import Foundation
import Combine

final class PaintCalculatorViewModel: ObservableObject {
    // MARK: - Dependencies
    private let saveRecordUseCase: SaveCalculationHistoryRecordUseCase
    private let useCase: PaintCalculationUseCase
    
    // MARK: - Properties
    @Published var area: String = ""
    @Published var wallWidth: String = ""
    @Published var wallHeight: String = ""
    @Published var coats: String = ""
    @Published var coveragePerLiter: String = ""
    @Published var wastePercent: String = ""
    @Published var pricePerLiter: String = ""
    
    @Published private(set) var result: PaintCalculatorResult?
    @Published private(set) var canCalculate: Bool = false
    @Published private(set) var canSave: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        saveRecordUseCase: SaveCalculationHistoryRecordUseCase,
        useCase: PaintCalculationUseCase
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
        let fieldsPublisher = Publishers.CombineLatest4(
            Publishers.CombineLatest4($area, $wallWidth, $wallHeight, $coats),
            Publishers.CombineLatest3($coveragePerLiter, $wastePercent, $pricePerLiter),
            Just(()),
            Just(())
        )
        .map { firstGroup, secondGroup, _, _ in
            [
                firstGroup.0,
                firstGroup.1,
                firstGroup.2,
                firstGroup.3,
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
    
    private func makeInput() -> PaintCalculatorInput? {
        guard
            let area = CalculatorFormatting.double(from: area),
            let wallWidth = CalculatorFormatting.double(from: wallWidth),
            let wallHeight = CalculatorFormatting.double(from: wallHeight),
            let coats = CalculatorFormatting.double(from: coats),
            let coveragePerLiter = CalculatorFormatting.double(from: coveragePerLiter),
            let wastePercent = CalculatorFormatting.double(from: wastePercent),
            let pricePerLiter = CalculatorFormatting.double(from: pricePerLiter)
        else {
            return nil
        }
        
        return PaintCalculatorInput(
            area: area,
            wallWidth: wallWidth,
            wallHeight: wallHeight,
            coats: coats,
            coveragePerLiter: coveragePerLiter,
            wastePercent: wastePercent,
            pricePerLiter: pricePerLiter
        )
    }
}
