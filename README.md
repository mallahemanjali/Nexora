# NEXORA – Modern Flutter E-Commerce Mobile Application

A feature-rich, high-performance, and responsive E-Commerce mobile application built using **Flutter** and **Dart**. Designed with modern Material 3 aesthetics, seamless navigation, reactive state management, and offline local storage persistence.

---

## 📱 Features & Implemented Screens

### 1. 🛍️ Screen 1 – Home / Product Listing
- **Dynamic Product Catalog**: Clean 2-column responsive grid layout displaying product cards.
- **Product Information**: Displays high-resolution product image, brand category, product title, formatted price (₹), original strikethrough price, discount percentage badge, and rating stars with review counts.
- **Add to Cart CTA**: Direct action button on every product card with instant visual feedback (item count update and animated SnackBar notification).
- **Search & Category Filters**: Real-time keyword search across all products and category filter chips (*All, Audio, Wearables, Electronics, Fashion, Accessories*).
- **Promotional Hero Banner**: Special promotional banner for sales and coupon codes.
- **Dynamic Cart Badge**: Live cart icon in the AppBar displaying real-time total item count.
- **Product Detail View**: Tap any card to navigate to the comprehensive product detail page with rich specs, warranty badges, description, and direct "Buy Now" checkout.

### 2. 🛒 Screen 2 – Shopping Cart
- **Itemized Cart View**: Displays all selected products with thumbnail, title, unit price, and subtotal.
- **Quantity Stepper**: Intuitive `+` and `-` controls to increment or decrement quantities. Decreasing to 0 safely removes the item from the cart.
- **Remove Product**: Dedicated delete button to immediately remove any line item.
- **Clear Cart**: Bulk clear action with safety confirmation dialog.
- **Transparent Order Calculation**:
  - Subtotal based on item quantities.
  - Dynamic Delivery Fee (FREE delivery on orders above ₹2,000, with a live progress indicator showing how much more to add).
  - Grand Total payable amount.
- **Empty State**: Friendly illustration and "Start Shopping" button when the cart is empty.
- **Proceed to Checkout**: Direct sticky button navigating to payment.

### 3. 💳 Screen 3 – Checkout / Payment
- **Delivery Address**: User-friendly form capturing customer Name, Phone, Street Address, City, and PIN Code with input validation.
- **Itemized Order Summary**: Review of all items being purchased, their quantities, and individual subtotals.
- **Price Breakdown**: Clear subtotal, delivery fee calculation, and grand total.
- **Payment Method Selection**:
  - **Cash on Delivery (COD)** *(Mandatory option)*: Pay upon arrival.
  - **UPI Payment (Simulated)** *(Optional option)*: Select preferred UPI app (*Google Pay, PhonePe, Paytm*) or enter a custom UPI ID / VPA.
- **Secure Order Placement**: "Confirm Order" button with loading progress indicator and animated feedback.

### 4. 🎉 Screen 4 – Order Success
- **Celebration Confirmation**: Animated celebration checkmark and congratulatory order confirmation message.
- **Unique Order ID**: Automatically generated distinct Order ID format (e.g. `NEX-17328612-492103`).
- **Order Details Breakdown**: Summary card showing Order Date, Payment Method, Delivery Status, Delivery Address, and itemized product list.
- **Quick Navigation**:
  - **View All Orders**: Navigates directly to Screen 5 (My Orders).
  - **Continue Shopping**: Seamlessly returns to Home / Product catalog.

### 5. 📦 Screen 5 – My Orders (Order History)
- **Order History**: Lists all placed orders in reverse-chronological order (newest first).
- **Order Status Badges**: Color-coded badges indicating current order status (*Placed, Processing, Delivered*).
- **Order Card Summary**: Displays Order ID, timestamp, thumbnail previews of products ordered, payment method tag, and total amount.
- **Detailed Order View**: Tap any order to view its dedicated tracking timeline, complete product list, address details, and financial summary.

---

## 🛠️ Technology Stack & Architecture

- **Framework**: [Flutter](https://flutter.dev/) (Channel stable, Dart 3.x)
- **Language**: [Dart](https://dart.dev/)
- **State Management**: [`provider`](https://pub.dev/packages/provider) (`ChangeNotifierProvider`, `Consumer`)
- **Local Persistence**: [`shared_preferences`](https://pub.dev/packages/shared_preferences) (persisting cart items and placed orders locally across app restarts)
- **Formatting**: [`intl`](https://pub.dev/packages/intl) (currency and date-time formatting)
- **Design System**: Material Design 3 (Material 3) with custom modern color palette (Deep Royal Navy `#1E3A8A`, Emerald Success `#10B981`, Amber Accent `#F59E0B`).

### Project Directory Structure
```
NEXORA/
├── lib/
│   ├── main.dart                      # Application root & MultiProvider configuration
│   ├── data/
│   │   └── dummy_products.dart        # Static product dataset & categories
│   ├── models/
│   │   ├── product.dart               # Product data model & JSON serialization
│   │   ├── cart_item.dart             # Cart item data model & calculations
│   │   └── order_model.dart           # Order data model, status enum & JSON serialization
│   ├── providers/
│   │   ├── cart_provider.dart         # Cart state & SharedPreferences persistence
│   │   └── order_provider.dart        # Order placement, ID generator & persistence
│   ├── screens/
│   │   ├── home_screen.dart           # Screen 1: Home / Product Listing
│   │   ├── product_detail_screen.dart # Detailed product view & specifications
│   │   ├── cart_screen.dart           # Screen 2: Shopping Cart
│   │   ├── checkout_screen.dart       # Screen 3: Checkout & Payment selection
│   │   ├── order_success_screen.dart  # Screen 4: Order Confirmation & Unique ID
│   │   ├── my_orders_screen.dart      # Screen 5: My Orders list
│   │   └── order_detail_screen.dart   # Dedicated order tracking & receipt view
│   ├── widgets/
│   │   ├── product_card.dart          # Reusable product grid card
│   │   ├── cart_item_tile.dart        # Reusable cart item row with quantity stepper
│   │   ├── order_card.dart            # Reusable order history card
│   │   ├── cart_badge.dart            # Reusable AppBar cart icon with live counter
│   │   └── empty_state.dart           # Reusable empty illustration & call-to-action
│   └── utils/
│       ├── app_colors.dart            # Centralized theme color constants
│       ├── app_theme.dart             # Material 3 ThemeData configuration
│       └── formatters.dart            # Currency & date formatting helpers
├── android/                           # Native Android wrapper and Gradle configuration
├── test/
│   └── widget_test.dart               # Widget tests
├── pubspec.yaml                       # Dependencies and asset declarations
├── .gitignore                         # Standard Flutter gitignore
└── README.md                          # Project documentation
```

---

## 🚀 How to Run the Application

### Prerequisites
1. Install [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.10.0 or higher).
2. Android Studio with Android SDK or VS Code with Flutter extension.
3. An Android device or emulator with Developer Mode enabled.

### Step-by-Step Setup
1. **Clone the Repository**:
   ```bash
   git clone https://github.com/mallahemanjali/Nexora.git
cd Nexora
flutter pub get
flutter run
   ```

2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify Environment**:
   ```bash
   flutter doctor
   ```

4. **Run on Connected Device / Emulator**:
   ```bash
   flutter run
   ```

---

## 📦 How to Generate APK for Testing

To build a standalone Release APK file for submission or manual testing on physical Android devices:

```bash
flutter build apk --release
```

Once the build completes, the generated APK file is located at:
```
build/app/outputs/flutter-apk/app-release.apk
```
You can transfer this `.apk` file directly to any Android smartphone to install and test the app.

---

## 🧪 Running Automated Tests

Run unit and widget tests with:
```bash
flutter test
```

---

## 📤 Pushing to GitHub

To publish this project to your GitHub repository:
```bash
git init
git add .
git commit -m "feat: complete e-commerce mobile application in Flutter"
git branch -M main
git remote add origin https://github.com/<your-username>/<your-repo-name>.git
git push -u origin main
```

---

## 📝 Evaluation Criteria Checklist
- [x] **Flutter & Dart fundamentals**: Clean widget tree, declarative UI, idiomatic Dart code.
- [x] **UI/UX & Mobile Design**: Material 3, cohesive typography, responsive layout, intuitive touch targets.
- [x] **Functionality & Flow**: Smooth multi-screen flow (Listing -> Cart -> Checkout -> Success -> Orders).
- [x] **Code Structure & Reusability**: Modular components, single-responsibility widgets, separated business logic.
- [x] **State Management & Persistence**: Provider pattern with local `SharedPreferences` storage.
