import Foundation
import Combine

final class ConcreteCalculatorViewModel: ObservableObject {
    // MARK: - Dependencies
    private let saveRecordUseCase: SaveCalculationHistoryRecordUseCase
    private let useCase: ConcreteCalculationUseCase
    
    // MARK: - Properties
    @Published var surfaceWidth: String = ""
    @Published var surfaceLength: String = ""
    @Published var thickness: String = ""
    @Published var wastePercent: String = ""
    @Published var pricePerCubicMeter: String = ""
    
    @Published private(set) var result: ConcreteCalculatorResult?
    @Published private(set) var canCalculate: Bool = false
    @Published private(set) var canSave: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    // MARK: - Init
    init(
        saveRecordUseCase: SaveCalculationHistoryRecordUseCase,
        useCase: ConcreteCalculationUseCase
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
            Publishers.CombineLatest3($surfaceWidth, $surfaceLength, $thickness),
            Publishers.CombineLatest($wastePercent, $pricePerCubicMeter)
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
    
    private func makeInput() -> ConcreteCalculatorInput? {
        guard
            let surfaceWidth = CalculatorFormatting.double(from: surfaceWidth),
            let surfaceLength = CalculatorFormatting.double(from: surfaceLength),
            let thickness = CalculatorFormatting.double(from: thickness),
            let wastePercent = CalculatorFormatting.double(from: wastePercent),
            let pricePerCubicMeter = CalculatorFormatting.double(from: pricePerCubicMeter)
        else {
            return nil
        }
        
        return ConcreteCalculatorInput(
            surfaceWidth: surfaceWidth,
            surfaceLength: surfaceLength,
            thickness: thickness,
            wastePercent: wastePercent,
            pricePerCubicMeter: pricePerCubicMeter
        )
    }
}
