# VEYRA Shop

A Flutter e-commerce app with a full shopping flow: browse, search, favorite, add to bag, check out and track orders. Products come from the public [DummyJSON](https://dummyjson.com) API plus the products an admin adds; accounts and user data (bag, favorites, addresses, orders, profile) live in Firebase.

The same app also has an **admin panel**: admins add, edit and delete products and move customer orders through their statuses.

Built as a portfolio project to show clean architecture, predictable state management and a polished UI. The interface follows a custom Figma design.

## Screenshots

<!-- Add your screenshots to docs/screenshots and keep these names. -->

| Home | Product details | Bag |
| :--: | :--: | :--: |
| <img src="docs/screenshots/home.png" alt="Home" height="480"> | <img src="docs/screenshots/product.png" alt="Product details" height="480"> | <img src="docs/screenshots/bag.png" alt="Bag" height="480"> |

| Checkout | Orders | Profile |
| :--: | :--: | :--: |
| <img src="docs/screenshots/checkout.png" alt="Checkout" height="480"> | <img src="docs/screenshots/orders.png" alt="Orders" height="480"> | <img src="docs/screenshots/profile.png" alt="Profile" height="480"> |

**Admin panel**

| Products | Add or edit a product | Orders |
| :--: | :--: | :--: |
| <img src="docs/screenshots/admin-products.png" alt="Admin products" height="480"> | <img src="docs/screenshots/admin-product-form.png" alt="Product form" height="480"> | <img src="docs/screenshots/admin-orders.png" alt="Admin orders" height="480"> |

## Features

- **Authentication**: register, sign in, password reset (Firebase Auth, Email/Password).
- **Catalog**: home (pull to refresh), categories, product listing, search and product details. Products added by an admin appear first, followed by the DummyJSON products.
- **Favorites**: saved per user and synced in real time.
- **Bag**: quantities, stock limits, a navigation badge and a free-shipping progress bar (free delivery from $100, otherwise $8).
- **Addresses**: add, edit, delete and set a default address.
- **Checkout**: pick an address and a payment method, then place the order. The order is written in a single batch and is safe to retry.
- **Orders**: history and details with a status timeline (Processing, Shipped, Delivered).
- **Profile**: edit your name and change your password (the current password is verified first).

### Admin panel

Admins see an **Admin panel** row at the top of their Profile. Everyone else never sees it, the route is guarded, and Firestore rules enforce it on the server.

- **Products**: list, add, edit and delete the products stored in Firestore. The form has title, description, price, discount, stock, brand, category (from the DummyJSON categories) and image links with a live preview. The price field is the original price; the price customers pay is the original minus the discount, and the form shows it while you type.
- **Orders**: a live list of every customer's orders with status filters (All, Processing, Shipped, Delivered) and counts. Opening an order shows its items, delivery address and payment, and lets the admin change its status. The customer's Orders screen updates in real time.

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
| Products API | DummyJSON (read-only), plus admin products in Firestore |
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
- The product repository merges the two product sources (admin products first, then DummyJSON) behind one interface, so no screen knows where a product comes from. Admin products are kept in a short in-memory cache and reloaded on pull to refresh.
- Cubits that depend on the signed-in user listen to the auth state, reset when the user changes and subscribe to Firestore snapshot streams.

## Firestore data model

```
admins/{uid}                exists = this user is an admin (created by hand, see below)
products/{id}               title, description, category, price, discountPercentage, rating, stock, thumbnail, brand, images, tags, createdAt
meta/productCounter         next (the next product id, starts at 1000)
users/{uid}                 name, email, createdAt
  cart/{productId}          quantity, addedAt
  favorites/{productId}     addedAt
  addresses/{addressId}     fullName, phone, street, city, notes, isDefault, createdAt
  orders/{orderId}          items, total, status, paymentMethod, address, createdAt
```

Security rules are in [`firestore.rules`](firestore.rules):

- Each user can only read and write their own data under `users/{uid}`.
- Any signed-in user can read products; only admins can create, update or delete them, and the product fields are validated.
- A user can create their own order but never delete it. After that only an admin can change it, and only its `status`.
- Admins read every customer's orders with a collection group query on `orders`.
- `admins/{uid}` can only be read by its owner and never written from the app, so nobody can make themselves an admin.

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
5. Make yourself an admin (optional): sign up in the app, copy your user id from **Authentication → Users**, then in **Firestore** create the document `admins/<your uid>` with any field (for example `role: admin`). The Admin panel row appears in your Profile.
6. Run the app:
   ```
   flutter run
   ```

## Known limitations

- Payment is a demo: no real payment is processed and card details are not collected.
- DummyJSON products are read-only because the API does not save changes. Only the products an admin adds in Firestore can be edited or deleted.
- Product images are links (there is no image upload).
- Admins are created by hand in the Firebase console; there is no screen to manage them.
- Deleting a product removes it from the shop, and bags or favorites that still hold it simply skip it. Placed orders keep their own copy of the item.
- Browsing requires an account (no guest mode).
- The profile has no photo upload, and the email address cannot be changed.

## Roadmap

Ideas for later: image upload for admin products, push notifications when an order status changes, and a way to feature products on the home screen.

## Author

Amal Nofal, Flutter developer. GitHub: [@amalnofal](https://github.com/amalnofal)