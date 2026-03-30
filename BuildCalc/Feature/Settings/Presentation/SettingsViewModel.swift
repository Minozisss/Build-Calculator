import Foundation
import Combine

final class SettingsViewModel {
    // MARK: - Dependencies
    private let factory: DocumentFactory
    private let appStoreID: String?
    
    // MARK: - Properties
    var privacyDocument: Document?
    var termsDocument: Document?
    
    var appStoreReviewURL: URL? {
        guard let appStoreID, !appStoreID.isEmpty else { return nil }
        
        return URL(string: "https://apps.apple.com/app/id\(appStoreID)?action=write-review")
    }
    
    // MARK: - Init
    init(factory: DocumentFactory, appStoreID: String? = nil) {
        self.factory = factory
        self.appStoreID = appStoreID
        loadDocuments()
    }
    
    // MARK: - Methods
    func document(for type: DocumentType) -> Document? {
        switch type {
        case .privacy:
            return privacyDocument
        case .terms:
            return termsDocument
        }
    }
    
    private func loadDocuments() {
        self.privacyDocument = factory.create(.privacy)
        self.termsDocument = factory.create(.terms)
    }
}
