import SwiftUI

struct BasketView: View {
    @Environment(BasketManager.self) private var basket
    @Environment(OrderManager.self) private var orderManager
    @State private var showOrderConfirmation = false
    @State private var lastOrder: Order?

    var body: some View {
        NavigationStack {
            Group {
                if basket.isEmpty {
                    emptyBasket
                } else {
                    basketContent
                }
            }
            .navigationTitle("Basket")
            .navigationBarTitleDisplayMode(.large)
            .alert("Order Placed!", isPresented: $showOrderConfirmation) {
                Button("OK") {}
            } message: {
                if let order = lastOrder {
                    Text("Your \(order.itemCount) pancake\(order.itemCount == 1 ? "" : "s") will be ready in about \(order.estimatedMinutes) minutes. Check the Orders tab to track your order!")
                }
            }
        }
    }

    private var emptyBasket: some View {
        ContentUnavailableView {
            Label("Empty Basket", systemImage: "basket")
        } description: {
            Text("Browse the menu and add some delicious Dutch pancakes!")
        }
    }

    private var basketContent: some View {
        List {
            Section {
                ForEach(basket.items) { item in
                    BasketItemRow(item: item)
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        basket.remove(basket.items[index].pancake)
                    }
                }
            } header: {
                Text("Your Items")
            }

            Section {
                HStack {
                    Text("Subtotal")
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(basket.totalPrice.formatted(.currency(code: "EUR")))
                }
                HStack {
                    Text("Service")
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("Free")
                        .foregroundStyle(.green)
                }
                HStack {
                    Text("Total")
                        .font(.headline)
                    Spacer()
                    Text(basket.totalPrice.formatted(.currency(code: "EUR")))
                        .font(.headline)
                }
            } header: {
                Text("Summary")
            }

            Section {
                Button {
                    placeOrder()
                } label: {
                    HStack {
                        Spacer()
                        Image(systemName: "paperplane.fill")
                        Text("Place Order")
                            .fontWeight(.semibold)
                        Spacer()
                    }
                    .padding(.vertical, 4)
                }
                .tint(.orange)
            }

            Section {
                Button(role: .destructive) {
                    basket.clear()
                } label: {
                    HStack {
                        Spacer()
                        Text("Clear Basket")
                        Spacer()
                    }
                }
            }
        }
    }

    private func placeOrder() {
        let order = orderManager.placeOrder(items: basket.items, totalPrice: basket.totalPrice)
        lastOrder = order
        basket.clear()
        showOrderConfirmation = true
    }
}

struct BasketItemRow: View {
    let item: BasketItem
    @Environment(BasketManager.self) private var basket

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(item.pancake.dutchName)
                    .font(.headline)
                Text(item.pancake.name)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 12) {
                Button {
                    basket.updateQuantity(for: item.pancake, quantity: item.quantity - 1)
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)

                Text("\(item.quantity)")
                    .font(.body.monospacedDigit().bold())
                    .frame(minWidth: 20)

                Button {
                    basket.updateQuantity(for: item.pancake, quantity: item.quantity + 1)
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(.orange)
                }
                .buttonStyle(.plain)
            }

            Text((item.pancake.price * Double(item.quantity)).formatted(.currency(code: "EUR")))
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 60, alignment: .trailing)
        }
        .padding(.vertical, 4)
    }
}

#Preview("With Items") {
    let basket = BasketManager()
    let _ = basket.add(Pancake.all[0], quantity: 2)
    let _ = basket.add(Pancake.all[3])
    let _ = basket.add(Pancake.all[7])

    BasketView()
        .environment(basket)
        .environment(OrderManager())
}

#Preview("Empty") {
    BasketView()
        .environment(BasketManager())
        .environment(OrderManager())
}
