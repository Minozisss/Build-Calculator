import Foundation
import SwiftUI

enum CalculatorType: String, CaseIterable, Identifiable {
    case paint
    case tile
    case flooring
    case wallpaper
    case concrete
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .paint:
            return "Paint Calculator"
        case .tile:
            return "Tile Calculator"
        case .flooring:
            return "Flooring Calculator"
        case .wallpaper:
            return "Wallpaper Calculator"
        case .concrete:
            return "Concrete Calculator"
        }
    }
    
    var shortTitle: String {
        switch self {
        case .paint:
            return "Paint"
        case .tile:
            return "Tile"
        case .flooring:
            return "Flooring"
        case .wallpaper:
            return "Wallpaper"
        case .concrete:
            return "Concrete"
        }
    }
    
    var description: String {
        switch self {
        case .paint:
            return "Estimate paint volume and approximate total cost."
        case .tile:
            return "Calculate tile count, covered area and cost."
        case .flooring:
            return "Estimate room area, package count and cost."
        case .wallpaper:
            return "Calculate wall area, roll count and cost."
        case .concrete:
            return "Estimate concrete volume and approximate cost."
        }
    }
    
    var cardDescription: String {
        switch self {
        case .paint:
            return "Walls, coats and cost"
        case .tile:
            return "Surface, tiles and price"
        case .flooring:
            return "Room area and packages"
        case .wallpaper:
            return "Walls, rolls and cost"
        case .concrete:
            return "Volume, waste and price"
        }
    }
    
    var imageResource: ImageResource {
        switch self {
        case .paint:
            return .Calculators.paint
        case .tile:
            return .Calculators.tile
        case .flooring:
            return .Calculators.flooring
        case .wallpaper:
            return .Calculators.wallpaper
        case .concrete:
            return .Calculators.concrete
        }
    }
}
