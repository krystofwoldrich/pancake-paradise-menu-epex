import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @Environment(BasketManager.self) private var basket
    @Environment(OrderManager.self) private var orderManager

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Menu", systemImage: "menucard", value: 0) {
                MenuView()
            }

            Tab(value: 1) {
                BasketView()
            } label: {
                Label("Basket", systemImage: "basket")
                    .environment(\.symbolVariants, .none)
            }
            .badge(basket.totalItems)

            Tab(value: 2) {
                OrderTrackingView()
            } label: {
                Label("Orders", systemImage: "clock")
            }
            .badge(orderManager.activeOrders.count)
        }
        .tint(.orange)
    }
}

#Preview {
    ContentView()
        .environment(BasketManager())
        .environment(OrderManager())
}
