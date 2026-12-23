# OpenFashion

A Flutter e-commerce application for fashion, focused on a smooth checkout experience with multiple payment methods.

> Convert UI/UX Design in Figma to Flutter Code

## ✨ Features

- Browse fashion products with a clean, modern UI
- Product details and cart management
- **Checkout flow** with address and shipping method
- **Multiple payment cards** with a swipeable carousel (Mastercard, Visa, and others)
- Card editing with persistent data per card
- CVV validation (3 digits) with a clear error state
- Payment success feedback (animated Snackbar)
- Consistent theming with `AppColors` and reusable widgets

## 💻 Tech Stack

| Category | Tools |
|----------|-------|
| Framework | Flutter |
| Language | Dart |
| UI | Material 3, `flutter_svg`, `gap` |
| Payment | `flutter_credit_card` |
| Icons | `ionicons`, `cupertino_icons`, custom SVGs |
| App Icons | `flutter_launcher_icons` |
| Lints | `flutter_lints` |

## 📋 Requirements

- Flutter SDK `^3.13.2`
- Android SDK `compileSdk 36` (or at least 34)
- iOS 12+ (for iOS builds)

## 🚀 Getting Started

1. **Clone the repository**

   ```bash
   git clone https://github.com/a7med3sfour099/OpenFashion.git
   cd OpenFashion
