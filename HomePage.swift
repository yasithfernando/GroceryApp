import SwiftUI
import SwiftData

struct HomePage: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var groceryItems: [GroceryItem]
    @State private var navigationPath = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(spacing: 20) {
                Text("Grocery Shop")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top)
                
                List {
                    ForEach(groceryItems) { item in
                        HStack {
                            Image(systemName: iconForItem(item.name))
                                .font(.title2)
                                .foregroundColor(.blue)
                                .frame(width: 30)
                            
                            VStack(alignment: .leading) {
                                Text(item.name)
                                    .font(.headline)
                                Text("$\(String(format: "%.2f", item.price))")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            HStack {
                                Button("-") {
                                    if item.quantity > 0 {
                                        item.quantity -= 1
                                    }
                                }
                                .disabled(item.quantity == 0)
                                .frame(width: 30, height: 30)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(15)
                                
                                Text("\(item.quantity)")
                                    .frame(minWidth: 30)
                                    .font(.headline)
                                
                                Button("+") {
                                    if item.quantity < 10 {
                                        item.quantity += 1
                                    }
                                }
                                .disabled(item.quantity == 10)
                                .frame(width: 30, height: 30)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(15)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                Button("Checkout") {
                    navigationPath.append("cart")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .cornerRadius(10)
                .padding(.horizontal)
            }
            .navigationDestination(for: String.self) { destination in
                if destination == "cart" {
                    CartPage()
                }
            }
        }
        .onAppear {
            setupGroceryItems()
        }
    }
    
    private func setupGroceryItems() {
        if groceryItems.isEmpty {
            let items = [
                GroceryItem(name: "Broccoli", price: 8.00),
                GroceryItem(name: "Banana", price: 10.00),
                GroceryItem(name: "Avocado", price: 7.00),
                GroceryItem(name: "Chicken", price: 20.00),
                GroceryItem(name: "Water", price: 5.00)
            ]
            
            for item in items {
                modelContext.insert(item)
            }
        }
    }
    
    private func iconForItem(_ itemName: String) -> String {
        switch itemName.lowercased() {
        case "broccoli":
            return "leaf.fill"
        case "banana":
            return "leaf.fill"
        case "avocado":
            return "leaf.fill"
        case "chicken":
            return "bird.fill"
        case "water":
            return "drop.fill"
        default:
            return "questionmark.circle.fill"
        }
    }
}
