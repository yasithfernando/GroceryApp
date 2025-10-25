# Grocery Shop App

A simple Swift app using SwiftData for managing grocery item purchases.

## Features

- **Home Page**: Display all 5 grocery items with their prices
- **Quantity Control**: Users can select up to 10 items of each grocery item
- **Cart Page**: Shows selected items, total amount, and previous purchase amount
- **Persistent Storage**: Previous purchase amounts are saved using SwiftData
- **Responsive Design**: Supports multiple screen sizes including iPhone SE

## Grocery Items

| Item | Price |
|------|-------|
| Broccoli | $8.00 |
| Banana | $10.00 |
| Avocado | $7.00 |
| Chicken | $20.00 |
| Water | $5.00 |

## How to Use

1. **Select Items**: Use the + and - buttons to adjust quantities (max 10 per item)
2. **Checkout**: Click the "Checkout" button to proceed to cart
3. **View Cart**: See your selected items, individual totals, and net amount
4. **Previous Purchase**: The app displays your previous purchase amount in a green box
5. **Back to Shop**: Return to the home page to make another purchase

## Technical Details

- Built with SwiftUI and SwiftData
- Uses `@Model` for data persistence
- Navigation between pages using `NavigationStack`
- Automatic bill generation on checkout
- Data persistence across app launches

## Files Structure

- `GroceryApp.swift` - Main app entry point with SwiftData configuration
- `Models.swift` - SwiftData models for GroceryItem and Purchase
- `HomePage.swift` - Home page with grocery items list and quantity controls
- `CartPage.swift` - Cart page showing selected items and totals

## Requirements Met

✅ Multiple screen size support  
✅ Two pages: Home Page and Cart Page  
✅ Grocery items with names and prices  
✅ Quantity selection (max 10 per item)  
✅ Checkout button navigation  
✅ New bill generation on checkout  
✅ Empty cart indication  
✅ Total value display  
✅ Previous purchase amount display  
✅ Persistent storage of previous amounts  
✅ Green colored box for previous purchase display
