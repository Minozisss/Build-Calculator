import SwiftUI
import StoreKit

struct SettingsScreen: View {
    // MARK: - Properties
    var viewModel: SettingsViewModel
    
    @Environment(\.openURL) private var openURL
    @Environment(\.requestReview) private var requestReview
    @State private var selectedDocument: Document?
    
    private let title: String = "Settings"
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 0) {
            Text(title)
                .bungeeFont(40)
                .foregroundStyle(.appWhite)
                .shadow(color: .black.opacity(0.25), radius: 0, x: 0, y: 4)
                .padding(.top, 36)
            
            Spacer()
                .frame(height: 150)
            
            VStack(spacing: 44) {
                SettingButton(title: "PRIVACY\nPOLICY") {
                    selectedDocument = viewModel.document(for: .privacy)
                }
                
                SettingButton(title: "TERMS") {
                    selectedDocument = viewModel.document(for: .terms)
                }
                
                SettingButton(title: "RATE US") {
                    openRateUs()
                }
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            Image(.Background.yellow)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
        }
        .sheet(item: $selectedDocument) { document in
            SettingDocumentSheet(document: document)
        }
    }
    
    // MARK: - Methods
    private func openRateUs() {
        guard let url = viewModel.appStoreReviewURL else {
            requestReview()
            return
        }
        
        openURL(url)
    }
}

#if DEBUG
#Preview {
    SettingsScreen(viewModel: .init(factory: DocumentFactoryImpl()))
}
#endif
