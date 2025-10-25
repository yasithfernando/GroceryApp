import Foundation
import SwiftData

@Model
class GroceryItem {
    var name: String
    var price: Double
    var quantity: Int
    
    init(name: String, price: Double, quantity: Int = 0) {
        self.name = name
        self.price = price
        self.quantity = quantity
    }
}

@Model
class Purchase {
    var totalAmount: Double
    var date: Date
    
    init(totalAmount: Double, date: Date = Date()) {
        self.totalAmount = totalAmount
        self.date = date
    }
}
