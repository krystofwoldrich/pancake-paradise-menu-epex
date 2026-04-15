import Foundation
import SwiftUI

@Observable
final class OrderManager {
    var orders: [Order] = []

    var activeOrders: [Order] {
        orders.filter { !$0.isComplete }
    }

    var completedOrders: [Order] {
        orders.filter { $0.isComplete }
    }

    var hasActiveOrders: Bool {
        !activeOrders.isEmpty
    }

    func placeOrder(items: [BasketItem], totalPrice: Double) -> Order {
        let maxPrepTime = items.map { $0.pancake.prepTimeMinutes * $0.quantity }.max() ?? 10
        let estimatedMinutes = min(maxPrepTime + 3, 20)
        let order = Order(
            items: items,
            totalPrice: totalPrice,
            placedAt: Date(),
            estimatedMinutes: estimatedMinutes
        )
        orders.insert(order, at: 0)
        return order
    }

    func markComplete(_ order: Order) {
        if let index = orders.firstIndex(where: { $0.id == order.id }) {
            orders[index].isComplete = true
        }
    }

    func clearCompleted() {
        orders.removeAll { $0.isComplete }
    }
}
