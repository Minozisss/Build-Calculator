import Foundation

enum DocumentType {
    case privacy, terms
}

protocol DocumentFactory {
    func create(_ type: DocumentType) -> Document
}
