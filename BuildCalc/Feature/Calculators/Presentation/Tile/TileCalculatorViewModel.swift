import Foundation
import Combine

final class TileCalculatorViewModel: ObservableObject {
    // MARK: - Dependencies
    private let saveRecordUseCase: SaveCalculationHistoryRecordUseCase
    private let useCase: TileCalculationUseCase
    
    // MARK: - Properties
    @Published var surfaceWidth: String = ""
    @Published var surfaceHeight: String = ""
    @Published var tileWidth: String = ""
    @Published var tileHeight: String = ""
    @Published var wastePercent: String = ""
    @Published var pricePerSquareMeter: String = ""
    @Published var pricePerBox: String = ""
    
    @Published private(set) var result: TileCalculatorResult?
    @Published private(set) var canCalculate: Bool = false
    @Published private(set) var canSave: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        saveRecordUseCase: SaveCalculationHistoryRecordUseCase,
        useCase: TileCalculationUseCase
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
            Publishers.CombineLatest4($surfaceWidth, $surfaceHeight, $tileWidth, $tileHeight),
            Publishers.CombineLatest3($wastePercent, $pricePerSquareMeter, $pricePerBox),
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
    
    private func makeInput() -> TileCalculatorInput? {
        guard
            let surfaceWidth = CalculatorFormatting.double(from: surfaceWidth),
            let surfaceHeight = CalculatorFormatting.double(from: surfaceHeight),
            let tileWidth = CalculatorFormatting.double(from: tileWidth),
            let tileHeight = CalculatorFormatting.double(from: tileHeight),
            let wastePercent = CalculatorFormatting.double(from: wastePercent),
            let pricePerSquareMeter = CalculatorFormatting.double(from: pricePerSquareMeter),
            let pricePerBox = CalculatorFormatting.double(from: pricePerBox)
        else {
            return nil
        }
        
        return TileCalculatorInput(
            surfaceWidth: surfaceWidth,
            surfaceHeight: surfaceHeight,
            tileWidth: tileWidth,
            tileHeight: tileHeight,
            wastePercent: wastePercent,
            pricePerSquareMeter: pricePerSquareMeter,
            pricePerBox: pricePerBox
        )
    }
}
