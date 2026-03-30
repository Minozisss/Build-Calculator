import Foundation
import Combine

final class FlooringCalculatorViewModel: ObservableObject {
    // MARK: - Dependencies
    private let saveRecordUseCase: SaveCalculationHistoryRecordUseCase
    private let useCase: FlooringCalculationUseCase
    
    // MARK: - Properties
    @Published var roomWidth: String = ""
    @Published var roomLength: String = ""
    @Published var packageCoverage: String = ""
    @Published var wastePercent: String = ""
    @Published var pricePerPackage: String = ""
    
    @Published private(set) var result: FlooringCalculatorResult?
    @Published private(set) var canCalculate: Bool = false
    @Published private(set) var canSave: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        saveRecordUseCase: SaveCalculationHistoryRecordUseCase,
        useCase: FlooringCalculationUseCase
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
            Publishers.CombineLatest3($roomWidth, $roomLength, $packageCoverage),
            Publishers.CombineLatest($wastePercent, $pricePerPackage)
        )
        .map { firstGroup, secondGroup in
            [
                firstGroup.0,
                firstGroup.1,
                firstGroup.2,
                secondGroup.0,
                secondGroup.1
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
    
    private func makeInput() -> FlooringCalculatorInput? {
        guard
            let roomWidth = CalculatorFormatting.double(from: roomWidth),
            let roomLength = CalculatorFormatting.double(from: roomLength),
            let packageCoverage = CalculatorFormatting.double(from: packageCoverage),
            let wastePercent = CalculatorFormatting.double(from: wastePercent),
            let pricePerPackage = CalculatorFormatting.double(from: pricePerPackage)
        else {
            return nil
        }
        
        return FlooringCalculatorInput(
            roomWidth: roomWidth,
            roomLength: roomLength,
            packageCoverage: packageCoverage,
            wastePercent: wastePercent,
            pricePerPackage: pricePerPackage
        )
    }
}
