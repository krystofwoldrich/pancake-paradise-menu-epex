import SwiftUI

struct OrderTrackingView: View {
    @Environment(OrderManager.self) private var orderManager
    @State private var now = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            Group {
                if orderManager.orders.isEmpty {
                    emptyOrders
                } else {
                    orderList
                }
            }
            .navigationTitle("Orders")
            .navigationBarTitleDisplayMode(.large)
            .onReceive(timer) { time in
                now = time
                checkCompletedOrders()
            }
        }
    }

    private var emptyOrders: some View {
        ContentUnavailableView {
            Label("No Orders", systemImage: "clock")
        } description: {
            Text("Place an order from the menu and track it here!")
        }
    }

    private var orderList: some View {
        List {
            if !orderManager.activeOrders.isEmpty {
                Section("Active Orders") {
                    ForEach(orderManager.activeOrders) { order in
                        ActiveOrderCard(order: order, now: now)
                    }
                }
            }

            if !orderManager.completedOrders.isEmpty {
                Section {
                    ForEach(orderManager.completedOrders) { order in
                        CompletedOrderRow(order: order)
                    }
                } header: {
                    HStack {
                        Text("Completed")
                        Spacer()
                        if orderManager.completedOrders.count > 1 {
                            Button("Clear All") {
                                withAnimation {
                                    orderManager.clearCompleted()
                                }
                            }
                            .font(.caption)
                        }
                    }
                }
            }
        }
    }

    private func checkCompletedOrders() {
        for order in orderManager.activeOrders {
            if order.remainingSeconds(now: now) == 0 {
                orderManager.markComplete(order)
            }
        }
    }
}

struct ActiveOrderCard: View {
    let order: Order
    let now: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Status header
            HStack {
                statusIcon
                VStack(alignment: .leading, spacing: 2) {
                    Text(order.status(now: now).rawValue)
                        .font(.headline)
                    Text("\(order.itemCount) pancake\(order.itemCount == 1 ? "" : "s")")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                timerDisplay
            }

            // Progress bar
            ProgressView(value: order.progress(now: now))
                .tint(progressColor)
                .animation(.easeInOut(duration: 0.5), value: order.progress(now: now))

            // Steps
            HStack(spacing: 0) {
                stepIndicator("Ordered", completed: true)
                stepLine(active: order.progress(now: now) >= 0.3)
                stepIndicator("Cooking", completed: order.progress(now: now) >= 0.3)
                stepLine(active: order.progress(now: now) >= 0.75)
                stepIndicator("Almost", completed: order.progress(now: now) >= 0.75)
                stepLine(active: order.progress(now: now) >= 1.0)
                stepIndicator("Ready", completed: order.progress(now: now) >= 1.0)
            }

            // Items summary
            VStack(alignment: .leading, spacing: 4) {
                ForEach(order.items) { item in
                    HStack {
                        Text("\(item.quantity)x")
                            .font(.caption.monospacedDigit())
                            .foregroundStyle(.secondary)
                        Text(item.pancake.dutchName)
                            .font(.caption)
                    }
                }
            }
            .padding(.top, 4)

            // Total
            HStack {
                Text("Total")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(order.totalPrice.formatted(.currency(code: "EUR")))
                    .font(.subheadline.bold())
            }
        }
        .padding(.vertical, 8)
    }

    @ViewBuilder
    private var statusIcon: some View {
        let status = order.status(now: now)
        ZStack {
            Circle()
                .fill(progressColor.opacity(0.15))
                .frame(width: 40, height: 40)
            Group {
                switch status {
                case .preparing:
                    Image(systemName: "receipt")
                case .cooking:
                    Image(systemName: "frying.pan.fill")
                case .almostReady:
                    Image(systemName: "bell.fill")
                case .ready:
                    Image(systemName: "checkmark.circle.fill")
                }
            }
            .foregroundStyle(progressColor)
        }
    }

    private var timerDisplay: some View {
        let remaining = order.remainingSeconds(now: now)
        let minutes = remaining / 60
        let seconds = remaining % 60

        return VStack(alignment: .trailing, spacing: 2) {
            Text(String(format: "%d:%02d", minutes, seconds))
                .font(.title2.monospacedDigit().bold())
                .foregroundStyle(remaining < 60 ? .green : .primary)
            Text("remaining")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .contentTransition(.numericText())
        .animation(.linear(duration: 0.3), value: remaining)
    }

    private var progressColor: Color {
        switch order.status(now: now) {
        case .preparing: .blue
        case .cooking: .orange
        case .almostReady: .yellow
        case .ready: .green
        }
    }

    private func stepIndicator(_ label: String, completed: Bool) -> some View {
        VStack(spacing: 4) {
            Circle()
                .fill(completed ? progressColor : Color(.systemGray4))
                .frame(width: 10, height: 10)
            Text(label)
                .font(.system(size: 9))
                .foregroundStyle(completed ? .primary : .tertiary)
        }
        .frame(maxWidth: .infinity)
    }

    private func stepLine(active: Bool) -> some View {
        Rectangle()
            .fill(active ? progressColor : Color(.systemGray4))
            .frame(height: 2)
            .frame(maxWidth: .infinity)
            .offset(y: -6)
    }
}

struct CompletedOrderRow: View {
    let order: Order

    var body: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)

            VStack(alignment: .leading, spacing: 2) {
                Text("\(order.itemCount) pancake\(order.itemCount == 1 ? "" : "s")")
                    .font(.subheadline)
                Text(order.placedAt.formatted(date: .omitted, time: .shortened))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(order.totalPrice.formatted(.currency(code: "EUR")))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview("With Active Order") {
    let manager = OrderManager()
    let basket = BasketManager()
    let _ = manager.placeOrder(
        items: [
            BasketItem(pancake: Pancake.all[0], quantity: 2),
            BasketItem(pancake: Pancake.all[3], quantity: 1)
        ],
        totalPrice: 26.50
    )

    OrderTrackingView()
        .environment(manager)
        .environment(basket)
}

#Preview("Empty") {
    OrderTrackingView()
        .environment(OrderManager())
        .environment(BasketManager())
}
