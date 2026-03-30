import Foundation

struct CalculatorUseCases {
    let paint: PaintCalculationUseCase
    let tile: TileCalculationUseCase
    let flooring: FlooringCalculationUseCase
    let wallpaper: WallpaperCalculationUseCase
    let concrete: ConcreteCalculationUseCase
    
    init(
        paint: PaintCalculationUseCase = .init(),
        tile: TileCalculationUseCase = .init(),
        flooring: FlooringCalculationUseCase = .init(),
        wallpaper: WallpaperCalculationUseCase = .init(),
        concrete: ConcreteCalculationUseCase = .init()
    ) {
        self.paint = paint
        self.tile = tile
        self.flooring = flooring
        self.wallpaper = wallpaper
        self.concrete = concrete
    }
}
