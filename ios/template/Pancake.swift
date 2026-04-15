import Foundation

enum PancakeCategory: String, CaseIterable, Identifiable {
    case classic = "Klassiek"
    case sweet = "Zoet"
    case savory = "Hartig"
    case special = "Speciaal"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .classic: "circle.grid.2x2"
        case .sweet: "heart.fill"
        case .savory: "flame.fill"
        case .special: "star.fill"
        }
    }
}

struct Pancake: Identifiable, Hashable {
    let id: String
    let name: String
    let dutchName: String
    let description: String
    let ingredients: [String]
    let price: Double
    let category: PancakeCategory
    let systemImage: String
    let prepTimeMinutes: Int

    static let all: [Pancake] = [
        // Classic
        Pancake(
            id: "naturel",
            name: "Plain Pancake",
            dutchName: "Naturel",
            description: "A traditional Dutch pancake served with powdered sugar and butter. Simple, elegant, and the perfect canvas for any topping.",
            ingredients: ["Flour", "Eggs", "Milk", "Butter", "Powdered sugar"],
            price: 7.50,
            category: .classic,
            systemImage: "circle",
            prepTimeMinutes: 6
        ),
        Pancake(
            id: "stroop",
            name: "Syrup Pancake",
            dutchName: "Stroop",
            description: "Drizzled generously with authentic Dutch stroop (syrup). A beloved classic that captures the heart of Dutch pancake tradition.",
            ingredients: ["Flour", "Eggs", "Milk", "Butter", "Dutch syrup"],
            price: 8.50,
            category: .classic,
            systemImage: "drop.fill",
            prepTimeMinutes: 6
        ),
        Pancake(
            id: "boter-suiker",
            name: "Butter & Sugar",
            dutchName: "Boter & Suiker",
            description: "Golden butter melting into warm pancake with a generous sprinkle of fine sugar. The way oma used to make them.",
            ingredients: ["Flour", "Eggs", "Milk", "Butter", "Fine sugar"],
            price: 8.00,
            category: .classic,
            systemImage: "cube.fill",
            prepTimeMinutes: 6
        ),

        // Sweet
        Pancake(
            id: "appel-kaneel",
            name: "Apple & Cinnamon",
            dutchName: "Appel & Kaneel",
            description: "Loaded with caramelized Elstar apple slices and aromatic cinnamon. A warm hug on a plate, perfect for rainy Dutch afternoons.",
            ingredients: ["Flour", "Eggs", "Milk", "Elstar apples", "Cinnamon", "Brown sugar"],
            price: 11.50,
            category: .sweet,
            systemImage: "apple.logo",
            prepTimeMinutes: 10
        ),
        Pancake(
            id: "bosvruchten",
            name: "Forest Fruits",
            dutchName: "Bosvruchten",
            description: "Bursting with wild blueberries, raspberries, and blackberries topped with a cloud of whipped cream.",
            ingredients: ["Flour", "Eggs", "Milk", "Blueberries", "Raspberries", "Blackberries", "Whipped cream"],
            price: 12.50,
            category: .sweet,
            systemImage: "leaf.fill",
            prepTimeMinutes: 8
        ),
        Pancake(
            id: "nutella-banaan",
            name: "Nutella & Banana",
            dutchName: "Nutella & Banaan",
            description: "A decadent combination of warm Nutella and fresh banana slices. Finished with a dusting of powdered sugar.",
            ingredients: ["Flour", "Eggs", "Milk", "Nutella", "Banana", "Powdered sugar"],
            price: 12.00,
            category: .sweet,
            systemImage: "heart.circle.fill",
            prepTimeMinutes: 8
        ),
        Pancake(
            id: "slagroom-aardbei",
            name: "Strawberry & Cream",
            dutchName: "Slagroom & Aardbei",
            description: "Fresh Dutch strawberries nestled in pillowy whipped cream atop a golden pancake. Summer on a plate.",
            ingredients: ["Flour", "Eggs", "Milk", "Strawberries", "Whipped cream", "Vanilla sugar"],
            price: 12.50,
            category: .sweet,
            systemImage: "sparkles",
            prepTimeMinutes: 8
        ),

        // Savory
        Pancake(
            id: "spek",
            name: "Bacon Pancake",
            dutchName: "Spek",
            description: "Crispy Dutch bacon baked right into the pancake. Smoky, salty, and absolutely irresistible.",
            ingredients: ["Flour", "Eggs", "Milk", "Dutch bacon"],
            price: 10.50,
            category: .savory,
            systemImage: "flame",
            prepTimeMinutes: 9
        ),
        Pancake(
            id: "kaas",
            name: "Cheese Pancake",
            dutchName: "Kaas",
            description: "Filled with melted aged Gouda cheese. Rich, savory, and quintessentially Dutch.",
            ingredients: ["Flour", "Eggs", "Milk", "Aged Gouda cheese"],
            price: 10.50,
            category: .savory,
            systemImage: "triangle.fill",
            prepTimeMinutes: 9
        ),
        Pancake(
            id: "ham-kaas",
            name: "Ham & Cheese",
            dutchName: "Ham & Kaas",
            description: "A hearty combination of smoked ham and melted Gouda. The most popular savory pancake in the Netherlands.",
            ingredients: ["Flour", "Eggs", "Milk", "Smoked ham", "Gouda cheese"],
            price: 11.50,
            category: .savory,
            systemImage: "rectangle.stack.fill",
            prepTimeMinutes: 10
        ),
        Pancake(
            id: "champignon",
            name: "Mushroom Pancake",
            dutchName: "Champignon",
            description: "Sauteed mushrooms in garlic butter folded into a golden pancake. Earthy, aromatic, and deeply satisfying.",
            ingredients: ["Flour", "Eggs", "Milk", "Button mushrooms", "Garlic", "Butter", "Parsley"],
            price: 11.00,
            category: .savory,
            systemImage: "allergens.fill",
            prepTimeMinutes: 10
        ),

        // Special
        Pancake(
            id: "zalm-spinazie",
            name: "Salmon & Spinach",
            dutchName: "Zalm & Spinazie",
            description: "Smoked North Sea salmon with wilted spinach, creme fraiche, and a squeeze of lemon. An elegant choice.",
            ingredients: ["Flour", "Eggs", "Milk", "Smoked salmon", "Spinach", "Creme fraiche", "Lemon"],
            price: 14.50,
            category: .special,
            systemImage: "fish.fill",
            prepTimeMinutes: 12
        ),
        Pancake(
            id: "poffertjes",
            name: "Mini Dutch Pancakes",
            dutchName: "Poffertjes",
            description: "A plate of fluffy mini pancakes dusted with powdered sugar and topped with a knob of butter. A true Dutch icon.",
            ingredients: ["Flour", "Buckwheat flour", "Eggs", "Milk", "Yeast", "Butter", "Powdered sugar"],
            price: 10.00,
            category: .special,
            systemImage: "circle.grid.3x3.fill",
            prepTimeMinutes: 10
        ),
        Pancake(
            id: "chef-special",
            name: "Chef's Special",
            dutchName: "Pannenkoek van de Chef",
            description: "Today's creation: truffle-infused pancake with brie, caramelized onions, and wild rocket. Changes weekly.",
            ingredients: ["Flour", "Eggs", "Milk", "Truffle oil", "Brie cheese", "Caramelized onions", "Rocket"],
            price: 16.00,
            category: .special,
            systemImage: "star.circle.fill",
            prepTimeMinutes: 15
        ),
    ]

    static func byCategory() -> [(category: PancakeCategory, pancakes: [Pancake])] {
        PancakeCategory.allCases.map { category in
            (category: category, pancakes: all.filter { $0.category == category })
        }
    }
}
