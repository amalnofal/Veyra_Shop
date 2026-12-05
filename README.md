# VEYRA Shop

**Version 1.0** · customer app

A Flutter e-commerce app with a full shopping flow: browse, search, favorite, add to bag, check out and track orders. Products come from the public [DummyJSON](https://dummyjson.com) API; accounts and user data (bag, favorites, addresses, orders, profile) live in Firebase.

Built as a portfolio project to show clean architecture, predictable state management and a polished UI. The interface follows a custom Figma design.

## Screenshots

<!-- Add your screenshots to docs/screenshots and keep these names. -->

| Home | Product details | Bag |
| :--: | :--: | :--: |
| ![Home](docs/screenshots/home.png) | ![Product details](docs/screenshots/product.png) | ![Bag](docs/screenshots/bag.png) |

| Checkout | Orders | Profile |
| :--: | :--: | :--: |
| ![Checkout](docs/screenshots/checkout.png) | ![Orders](docs/screenshots/orders.png) | ![Profile](docs/screenshots/profile.png) |

## Features

- **Authentication**: register, sign in, password reset (Firebase Auth, Email/Password).
- **Catalog**: home, categories, product listing, search and product details.
- **Favorites**: saved per user and synced in real time.
- **Bag**: quantities, stock limits, a navigation badge and a free-shipping progress bar (free delivery from $100, otherwise $8).
- **Addresses**: add, edit, delete and set a default address.
- **Checkout**: pick an address and a payment method, then place the order. The order is written in a single batch and is safe to retry.
- **Orders**: history and details with a status timeline (Processing, Shipped, Delivered).
- **Profile**: edit your name and change your password (the current password is verified first).

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart 3) |
| Architecture | Clean Architecture + MVVM |
| State management | Cubit (`flutter_bloc`) |
| Dependency injection | `get_it` |
| Navigation | `go_router` (auth redirect, stateful shell with tabs) |
| Networking | `dio`, with `cached_network_image` for product images |
| Backend | Firebase Auth + Cloud Firestore |
| Products API | DummyJSON |
| UI | Material, `shimmer` loading placeholders, local Inter font |

## Architecture

Every feature is split into three layers:

```
lib/
  core/            shared code: constants, DI, routing, theme, widgets, utils
  features/
    <feature>/
      domain/        entities, repository contracts (pure Dart)
      data/          models, data sources, repository implementations
      presentation/  cubits, screens, widgets
```

- **Domain** holds the business rules and knows nothing about Flutter, Dio or Firebase (for example the shipping rule in `CartSummary`).
- **Data** talks to DummyJSON and Firestore and maps responses to entities. Repositories hide the data sources.
- **Presentation** contains the screens (UI only) and the cubits (presentation logic). Widgets never call an API or Firebase directly.
- Cubits that must survive navigation (auth, favorites, bag, addresses) are app-wide singletons. Screen-level cubits are created by the route.
- Cubits that depend on the signed-in user listen to the auth state, reset when the user changes and subscribe to Firestore snapshot streams.

## Firestore data model

```
users/{uid}                 name, email, createdAt
  cart/{productId}          quantity, addedAt
  favorites/{productId}     addedAt
  addresses/{addressId}     fullName, phone, street, city, notes, isDefault, createdAt
  orders/{orderId}          items, total, status, paymentMethod, address, createdAt
```

Security rules are in [`firestore.rules`](firestore.rules): each user can only read and write their own data, and an order can be created but never edited or deleted from the app.

## Getting started

1. Install Flutter (Dart `^3.14`) and run `flutter pub get`.
2. Use your own Firebase project: create one and connect it with the FlutterFire CLI:
   ```
   flutterfire configure
   ```
   This generates `lib/firebase_options.dart` and `android/app/google-services.json`.
3. In the Firebase console, enable **Authentication → Email/Password** and create a **Cloud Firestore** database.
4. Publish the rules, either by pasting `firestore.rules` in the console (Firestore → Rules) or with:
   ```
   firebase deploy --only firestore:rules
   ```
5. Run the app:
   ```
   flutter run
   ```

## Known limitations

- Payment is a demo: no real payment is processed and card details are not collected.
- Order status is set to Processing when the order is placed; there is no back office yet to change it.
- Product data is read-only and comes from DummyJSON, which does not save changes.
- Browsing requires an account (no guest mode).
- The profile has no photo upload, and the email address cannot be changed.

## Roadmap

- **Version 2:** an admin side to add, edit and delete products and to manage order statuses.

## Author

Amal Nofal, Flutter developer. GitHub: [@amalnofal](https://github.com/amalnofal)