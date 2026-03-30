import Foundation

final class DocumentFactoryImpl: DocumentFactory {
    func create(_ type: DocumentType) -> Document {
        switch type {
        case .privacy:
            return createPrivacyDocument()
        case .terms:
            return createTermsDocument()
        }
    }
    
    private func createPrivacyDocument() -> Document {
        Document(
            id: UUID(),
            title: "Privacy Policy",
            description: """
                
                """
        )
    }
    
    private func createTermsDocument() -> Document {
        Document(
            id: UUID(),
            title: "Terms",
            description: """
                
                """
            )
    }
}
