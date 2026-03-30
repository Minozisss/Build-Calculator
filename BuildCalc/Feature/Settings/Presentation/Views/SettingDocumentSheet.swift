import SwiftUI

struct SettingDocumentSheet: View {
    // MARK: - Properties
    let document: Document
    
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ZStack {
                Image(.Background.yellow)
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    Text(document.description)
                        .foregroundStyle(.appWhite)
                        .font(.system(size: 18, weight: .medium))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(document.title)
                        .bungeeFont(24)
                        .foregroundStyle(.appWhite)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundStyle(.appWhite)
                    .font(.system(size: 17, weight: .bold))
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
        .presentationDetents([.large])
    }
}
