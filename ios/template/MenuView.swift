import SwiftUI

struct MenuView: View {
    @Environment(BasketManager.self) private var basket

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    headerSection

                    ForEach(Pancake.byCategory(), id: \.category.id) { section in
                        categorySection(section.category, pancakes: section.pancakes)
                    }
                }
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("De Pannenkoek")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("🇳🇱")
                .font(.system(size: 48))
            Text("Welkom!")
                .font(.title.bold())
            Text("Authentic Dutch Pancakes since 1987")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(
            LinearGradient(
                colors: [Color.orange.opacity(0.15), Color.brown.opacity(0.08)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }

    private func categorySection(_ category: PancakeCategory, pancakes: [Pancake]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: category.icon)
                    .foregroundStyle(.orange)
                    .font(.title3)
                Text(category.rawValue)
                    .font(.title2.bold())
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)

            LazyVStack(spacing: 12) {
                ForEach(pancakes) { pancake in
                    NavigationLink(value: pancake) {
                        PancakeRow(pancake: pancake)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
        }
        .navigationDestination(for: Pancake.self) { pancake in
            PancakeDetailView(pancake: pancake)
        }
    }
}

struct PancakeRow: View {
    let pancake: Pancake
    @Environment(BasketManager.self) private var basket

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(categoryColor.opacity(0.15))
                    .frame(width: 56, height: 56)
                Image(systemName: pancake.systemImage)
                    .font(.title2)
                    .foregroundStyle(categoryColor)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(pancake.dutchName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                Text(pancake.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(pancake.price.formatted(.currency(code: "EUR")))
                    .font(.subheadline.bold())
                    .foregroundStyle(.primary)

                if basket.quantity(for: pancake) > 0 {
                    Text("\(basket.quantity(for: pancake)) in basket")
                        .font(.caption)
                        .foregroundStyle(.orange)
                        .fontWeight(.medium)
                }
            }

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(.background, in: RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.04), radius: 4, y: 2)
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

#Preview {
    MenuView()
        .environment(BasketManager())
        .environment(OrderManager())
}
