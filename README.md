# OpenFashion 👗

A modern Flutter e-commerce application for fashion, featuring a seamless checkout experience, multi-card payment management, and a clean, responsive UI.

> Converted from a UI/UX Figma design to production-ready Flutter code.

---

## ✨ Features

- 🛍️ **Product Catalog** – Browse fashion products with a clean, modern layout
- 🛒 **Shopping Cart** – Adjust quantities dynamically with real-time total calculation
- 📍 **Address Management** – Add and edit shipping addresses with form validation
- 💳 **Multi-Card Payment** – Swipeable card carousel supporting Mastercard, Visa, and others
- 🔒 **CVV Validation** – Enforces 3-digit CVV with clear error feedback
- ✏️ **Card Editing** – Edit saved card data per card index
- ✅ **Payment Success Feedback** – Animated green Snackbar on successful order placement
- 📱 **Responsive Layout** – Adapts to different screen sizes

---

## 🛠️ Tech Stack

| Category | Tools |
|----------|-------|
| Framework | Flutter |
| Language | Dart |
| State Management | `setState` (local state) |
| UI Components | Material 3, `flutter_svg`, `gap` |
| Payment Widgets | `flutter_credit_card` |
| Icons | `ionicons`, `cupertino_icons`, custom SVGs |
| App Icons | `flutter_launcher_icons` |
| Linting | `flutter_lints` |
| Testing | `flutter_test`, LCOV coverage |

---

## 📋 Requirements

- Flutter SDK `^3.13.2`
- Android SDK `compileSdk 36` (minimum 34)
- iOS 12+ (for iOS builds)

---

## 🚀 Getting Started

1. **Clone the repository**

   ```bash
   git clone https://github.com/a7med3sfour099/OpenFashion.git
   cd OpenFashion
