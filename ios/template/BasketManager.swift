import Foundation
import SwiftUI

@Observable
final class BasketManager {
    var items: [BasketItem] = []

    var totalPrice: Double {
        items.reduce(0) { $0 + ($1.pancake.price * Double($1.quantity)) }
    }

    var totalItems: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var isEmpty: Bool {
        items.isEmpty
    }

    func add(_ pancake: Pancake, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.pancake.id == pancake.id }) {
            items[index].quantity += quantity
        } else {
            items.append(BasketItem(pancake: pancake, quantity: quantity))
        }
    }

    func remove(_ pancake: Pancake) {
        items.removeAll { $0.pancake.id == pancake.id }
    }

    func updateQuantity(for pancake: Pancake, quantity: Int) {
        if quantity <= 0 {
            remove(pancake)
        } else if let index = items.firstIndex(where: { $0.pancake.id == pancake.id }) {
            items[index].quantity = quantity
        }
    }

    func clear() {
        items.removeAll()
    }

    func quantity(for pancake: Pancake) -> Int {
        items.first(where: { $0.pancake.id == pancake.id })?.quantity ?? 0
    }
}
