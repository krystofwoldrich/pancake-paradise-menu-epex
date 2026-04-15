import SwiftUI

@main
struct DePannenkoekApp: App {
    @UIApplicationDelegateAdaptor var delegate: AppDelegate
    @State private var basket = BasketManager()
    @State private var orderManager = OrderManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(basket)
                .environment(orderManager)
        }
    }
}
