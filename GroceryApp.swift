import SwiftUI
import SwiftData

@main
struct GroceryApp: App {
    var body: some Scene {
        WindowGroup {
            HomePage()
        }
        .modelContainer(for: [GroceryItem.self, Purchase.self])
    }
}
