import SwiftUI

struct CalculatorScreenContainer<Content: View>: View {
    // MARK: - Properties
    let title: String
    let onClose: () -> Void
    let onBackgroundTap: () -> Void
    @ViewBuilder let content: () -> Content
    
    @State private var keyboardHeight: CGFloat = 0
    
    // MARK: - Body
    var body: some View {
        GeometryReader { proxy in
            Color.clear
                .background {
                    Image(.Background.main)
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                }
                .overlay {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            CalculatorHeaderView(title: title, action: onClose)
                            
                            content()
                                .calculatorFormCardStyle(onTap: onBackgroundTap)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, bottomInset(for: proxy))
                    }
                    .scrollDismissesKeyboard(.never)
                }
                .ignoresSafeArea(.keyboard, edges: .bottom)
                .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)) { notification in
                    updateKeyboardHeight(notification: notification, safeAreaBottomInset: proxy.safeAreaInsets.bottom)
                }
                .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                    keyboardHeight = 0
                }
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer()
                        
                        Button("Done") {
                            onBackgroundTap()
                        }
                    }
                }
        }
    }
    
    // MARK: - Private Methods
    private func bottomInset(for proxy: GeometryProxy) -> CGFloat {
        max(keyboardHeight, 0) + proxy.safeAreaInsets.bottom + 24
    }
    
    private func updateKeyboardHeight(
        notification: Notification,
        safeAreaBottomInset: CGFloat
    ) {
        guard
            let frameValue = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect
        else {
            return
        }
        
        let screenHeight = UIScreen.main.bounds.height
        let overlap = max(screenHeight - frameValue.origin.y - safeAreaBottomInset, 0)
        
        keyboardHeight = overlap
    }
}
