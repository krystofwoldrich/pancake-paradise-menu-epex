import Foundation

struct BasketItem: Identifiable {
    let id = UUID()
    let pancake: Pancake
    var quantity: Int
}

enum OrderStatus: String {
    case preparing = "Preparing"
    case cooking = "Cooking"
    case almostReady = "Almost Ready"
    case ready = "Ready!"
}

struct Order: Identifiable {
    let id = UUID()
    let items: [BasketItem]
    let totalPrice: Double
    let placedAt: Date
    let estimatedMinutes: Int
    var isComplete: Bool = false

    var estimatedReadyAt: Date {
        placedAt.addingTimeInterval(TimeInterval(estimatedMinutes * 60))
    }

    func remainingSeconds(now: Date) -> Int {
        max(0, Int(estimatedReadyAt.timeIntervalSince(now)))
    }

    func progress(now: Date) -> Double {
        let total = TimeInterval(estimatedMinutes * 60)
        let elapsed = now.timeIntervalSince(placedAt)
        return min(1.0, max(0.0, elapsed / total))
    }

    func status(now: Date) -> OrderStatus {
        let p = progress(now: now)
        if p >= 1.0 { return .ready }
        if p >= 0.75 { return .almostReady }
        if p >= 0.3 { return .cooking }
        return .preparing
    }

    var itemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }
}
