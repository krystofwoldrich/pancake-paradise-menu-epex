import SwiftUI

struct PancakeDetailView: View {
    let pancake: Pancake
    @Environment(BasketManager.self) private var basket
    @State private var quantity = 1
    @State private var addedToBasket = false

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                heroSection
                detailsSection
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(pancake.dutchName)
        .navigationBarTitleDisplayMode(.inline)
        .overlay(alignment: .bottom) {
            addToBasketBar
        }
        .onAppear {
            let existing = basket.quantity(for: pancake)
            if existing > 0 {
                quantity = existing
            }
        }
    }

    private var heroSection: some View {
        ZStack {
            LinearGradient(
                colors: [categoryColor.opacity(0.2), categoryColor.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(categoryColor.opacity(0.15))
                        .frame(width: 120, height: 120)
                    Image(systemName: pancake.systemImage)
                        .font(.system(size: 48))
                        .foregroundStyle(categoryColor)
                }

                VStack(spacing: 6) {
                    Text(pancake.dutchName)
                        .font(.largeTitle.bold())
                    Text(pancake.name)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 20) {
                    Label(pancake.price.formatted(.currency(code: "EUR")), systemImage: "eurosign.circle.fill")
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Label("\(pancake.prepTimeMinutes) min", systemImage: "clock.fill")
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    Label(pancake.category.rawValue, systemImage: pancake.category.icon)
                        .font(.headline)
                        .foregroundStyle(categoryColor)
                }
            }
            .padding(.vertical, 32)
        }
    }

    private var detailsSection: some View {
        VStack(spacing: 20) {
            // Description
            VStack(alignment: .leading, spacing: 10) {
                SectionHeader(title: "About", icon: "text.quote")
                Text(pancake.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(18)
            .background(.background, in: RoundedRectangle(cornerRadius: 14))

            // Ingredients
            VStack(alignment: .leading, spacing: 10) {
                SectionHeader(title: "Ingredients", icon: "list.bullet")
                FlowLayout(spacing: 8) {
                    ForEach(pancake.ingredients, id: \.self) { ingredient in
                        Text(ingredient)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(categoryColor.opacity(0.1), in: Capsule())
                            .foregroundStyle(categoryColor)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(18)
            .background(.background, in: RoundedRectangle(cornerRadius: 14))

            Spacer().frame(height: 100)
        }
        .padding(16)
    }

    private var addToBasketBar: some View {
        VStack(spacing: 0) {
            Divider()
            HStack(spacing: 16) {
                // Quantity stepper
                HStack(spacing: 0) {
                    Button {
                        if quantity > 1 { quantity -= 1 }
                    } label: {
                        Image(systemName: "minus")
                            .frame(width: 44, height: 44)
                    }
                    .disabled(quantity <= 1)

                    Text("\(quantity)")
                        .font(.title3.bold())
                        .frame(width: 36)

                    Button {
                        if quantity < 10 { quantity += 1 }
                    } label: {
                        Image(systemName: "plus")
                            .frame(width: 44, height: 44)
                    }
                    .disabled(quantity >= 10)
                }
                .background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 12))

                // Add button
                Button {
                    let existing = basket.quantity(for: pancake)
                    if existing > 0 {
                        basket.updateQuantity(for: pancake, quantity: quantity)
                    } else {
                        basket.add(pancake, quantity: quantity)
                    }
                    addedToBasket = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        addedToBasket = false
                    }
                } label: {
                    HStack {
                        Image(systemName: addedToBasket ? "checkmark" : "basket.fill")
                        Text(addedToBasket ? "Added!" : "Add to Basket — \((pancake.price * Double(quantity)).formatted(.currency(code: "EUR")))")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                }
                .buttonStyle(.borderedProminent)
                .tint(addedToBasket ? .green : .orange)
                .animation(.easeInOut(duration: 0.2), value: addedToBasket)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial)
        }
    }

    private var categoryColor: Color {
        switch pancake.category {
        case .classic: .brown
        case .sweet: .pink
        case .savory: .orange
        case .special: .purple
        }
    }
}

struct SectionHeader: View {
    let title: String
    let icon: String

    var body: some View {
        Label(title, systemImage: icon)
            .font(.headline)
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layout(in: proposal.width ?? 0, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(in: bounds.width, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y), proposal: .unspecified)
        }
    }

    private func layout(in width: CGFloat, subviews: Subviews) -> (positions: [CGPoint], size: CGSize) {
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0
        var maxWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > width && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
            maxWidth = max(maxWidth, x)
        }

        return (positions, CGSize(width: maxWidth, height: y + rowHeight))
    }
}

#Preview {
    NavigationStack {
        PancakeDetailView(pancake: Pancake.all[3])
    }
    .environment(BasketManager())
}
