import SwiftUI
import SwiftData

struct CartPage: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var groceryItems: [GroceryItem]
    @Query(sort: \Purchase.date, order: .reverse) private var purchases: [Purchase]
    @Environment(\.dismiss) private var dismiss
    
    var selectedItems: [GroceryItem] {
        groceryItems.filter { $0.quantity > 0 }
    }
    
    var totalAmount: Double {
        selectedItems.reduce(0) { total, item in
            total + (item.price * Double(item.quantity))
        }
    }
    
    var previousPurchaseAmount: Double {
        purchases.first?.totalAmount ?? 0.0
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Your Cart")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top)
            
            if selectedItems.isEmpty {
                VStack(spacing: 20) {
                    Text("Your Cart is Empty")
                        .font(.title2)
                        .foregroundColor(.secondary)
                        .padding()
                    
                    if previousPurchaseAmount > 0 {
                        Text("Your previous deal with us was $\(String(format: "%.2f", previousPurchaseAmount))")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                }
            } else {
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(selectedItems) { item in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)
                                    Text("$\(String(format: "%.2f", item.price)) each")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .trailing) {
                                    Text("Qty: \(item.quantity)")
                                        .font(.subheadline)
                                    Text("$\(String(format: "%.2f", item.price * Double(item.quantity)))")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                }
                            }
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(10)
                        }
                        
                        Divider()
                        
                        HStack {
                            Text("Total Amount:")
                                .font(.title2)
                                .fontWeight(.bold)
                            Spacer()
                            Text("$\(String(format: "%.2f", totalAmount))")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                        }
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(10)
                        
                        if previousPurchaseAmount > 0 {
                            Text("Your previous deal with us was $\(String(format: "%.2f", previousPurchaseAmount))")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            
            Spacer()
            
            Button("Back to Shop") {
                dismiss()
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
            .padding(.horizontal)
            .padding(.bottom)
        }
        .onAppear {
            savePurchase()
        }
    }
    
    private func savePurchase() {
        let newPurchase = Purchase(totalAmount: totalAmount)
        modelContext.insert(newPurchase)
        
        // Reset quantities for next purchase
        for item in groceryItems {
            item.quantity = 0
        }
        
        try? modelContext.save()
    }
}
