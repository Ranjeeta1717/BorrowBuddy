import SwiftUI

@main
struct BorrowBuddyApp: App {
    @StateObject private var store = BorrowStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(store)
                .tint(Color.purple)
                .preferredColorScheme(.light)
        }
    }
}
