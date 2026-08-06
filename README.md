# SABORÉ — Kiosk Self-Service Ordering (Flutter MVP)

A frontend-only MVP of a self-service restaurant kiosk (McDonald's/BK/KFC-style), built for large touchscreens (22"–32"). **There is no backend.** Every screen is driven by mock repositories that simulate real network calls (`Future.delayed`), built against the same abstract contracts a REST backend will eventually implement — so plugging in a real API later means writing new repository classes, not touching UI or state logic.

## Running the project

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # generates *.freezed.dart / *.g.dart
flutter run                                                 # pick a device, or:
flutter run -d chrome
flutter run -d windows
```

Common commands:

- Tests: `flutter test`
- Lint: `flutter analyze`
- Format: `dart format .`
- Regenerate code after editing any `@freezed` model: `dart run build_runner build --delete-conflicting-outputs`

## Folder structure

```
lib/
  core/                     Cross-cutting, feature-agnostic code
    theme/                  Colors, text styles (Poppins/Google Fonts), ThemeData
    constants/              Spacing/radius/size/duration scales, tax rate, currency symbol
    localization/           Lightweight ES/EN string catalog + Riverpod locale provider
    utils/                  Currency formatting, phone/name validators, responsive grid helper
    widgets/                Reusable UI kit: buttons, cards, keyboards, header/footer,
                             overlays, dialogs, snackbars, loading/empty/error state views

  features/                 One folder per user-facing capability
    authentication/         Welcome, phone entry, name entry (screens 1-3)
    customer/                "Consultar Pedido" order-lookup screen
    catalog/                 Categories, product list, product customization (screens 4-6)
    cart/                    Cart screen (screen 7)
    checkout/                 Payment method, processing, success (screens 8-9)
    order/                    Thank-you screen (screen 10) + order placement
    <feature>/application/    Riverpod controllers/providers (the "presentation logic" layer)
    <feature>/presentation/   screens/ and widgets/

  shared/                   Code shared across features
    models/                  Freezed entities + enums (Category, Product, Extra, CartItem,
                              Customer, Order) — the domain layer
    repositories/            Abstract repository contracts — also domain layer
    mock/                    Seeded datasets + *RepositoryMock implementations + the
                              Riverpod providers that wire a repository to its contract —
                              the data layer, and the only place to touch for a real backend
    services/                Small infrastructure helpers (id generation)

  routing/                  GoRouter setup: route paths, page transitions, redirect guard
  main.dart                 App entry point (ProviderScope, theme, ResponsiveBreakpoints)

test/
  core/, shared/, features/ Unit tests for logic only (validators, formatters, models,
                             mock repositories, Riverpod controllers) — no widget/template
                             tests, since UI is verified by running the app, not asserting
                             on widget trees.
```

## Architecture

**Clean Architecture, mapped onto the folder structure above:**

| Layer | Where it lives | What it contains |
|---|---|---|
| Domain | `shared/models`, `shared/repositories` | Freezed entities/enums and abstract repository contracts. No Flutter or Riverpod imports. |
| Data | `shared/mock` | Mock datasets and `*RepositoryMock` classes implementing the domain contracts, each simulating latency with `Future.delayed`. |
| Presentation | `features/*/application`, `features/*/presentation` | Riverpod controllers depend only on the abstract repository type (never the mock directly); screens/widgets depend only on controllers and providers. |

**State management:** Riverpod only — no `setState`, no `Provider` package. Screens are `ConsumerWidget`s; all mutable state (form input, cart contents, checkout status, search query, etc.) lives in `Notifier`/`AsyncNotifier`/`FutureProvider` classes under each feature's `application/` folder. This was a hard requirement: even the on-screen numeric/QWERTY keyboards write into Riverpod controllers (`PhoneEntryController`, `NameEntryController`) rather than local widget state.

**Models:** Freezed + json_serializable. Every entity has `fromJson`/`toJson` generated even though the mock layer builds objects as plain Dart literals — this is what lets a future REST repository parse an actual HTTP response into the exact same model type the UI already renders.

## Navigation flow

```
Welcome ──▶ Phone ──▶ Name ──▶ Categories ──▶ Products ──▶ Customize ──▶ Cart ──▶ Checkout ──▶ Success ──▶ Thank you
   │                                                                                                            │
   └──▶ Track Order (order lookup by number)                              "Nuevo pedido" resets all state ◀────┘
```

- Implemented with `go_router`; each route uses a `CustomTransitionPage` (fade for welcome/thank-you, slide for the main linear flow, scale for customization/success) defined in `routing/page_transitions.dart`.
- A `redirect` guard in `routing/app_router.dart` sends any deep-link into catalog/cart/checkout/thank-you back to `/welcome` if the customer hasn't completed onboarding (`isCustomerIdentifiedProvider`).
- "Nuevo pedido" on the thank-you screen resets every session controller (customer, cart, checkout, order, phone/name entry) and routes back to `/welcome`, so the kiosk is ready for the next customer.

## Replacing the mock repositories with a real backend

Every mock repository implements an abstract contract from `shared/repositories/`. The **only** file that wires a concrete implementation to that contract is `shared/mock/repository_providers.dart`:

```dart
final catalogRepositoryProvider = Provider<CatalogRepository>((ref) => CatalogRepositoryMock());
```

To go live:

1. Create a REST implementation, e.g. `shared/rest/catalog_repository_rest.dart`, implementing `CatalogRepository` (same method signatures, now backed by `http`/`dio` calls that deserialize responses with the existing `Product.fromJson`/`Category.fromJson`).
2. Swap the instantiation in `repository_providers.dart`:
   ```dart
   final catalogRepositoryProvider = Provider<CatalogRepository>((ref) => CatalogRepositoryRest(ref.watch(apiClientProvider)));
   ```
3. Repeat per repository (`CustomerRepository`, `CheckoutRepository`, `OrderRepository`) as each backend endpoint becomes available — they can be swapped independently.

No screen, widget, or controller needs to change: they all depend on the abstract repository type, never on `*RepositoryMock` directly.

## Keeping this scalable

- **Adding a new feature**: create `features/<name>/application/` (controllers/providers) and `features/<name>/presentation/screens|widgets`. Add any new domain entity to `shared/models` and a contract to `shared/repositories` if it needs data access; add the mock implementation to `shared/mock`.
- **Adding a new screen to an existing feature**: add the screen under that feature's `presentation/screens/`, add its path to `routing/route_paths.dart`, and register the route in `routing/app_router.dart` with an explicit transition.
- **Reuse before you build**: check `core/widgets/` before writing a new button/card/state view — most screens are composed almost entirely from that kit plus `core/theme` and `core/constants`.
- **Business constants** (tax rate, currency symbol, phone digit length) live in `core/constants/app_constants.dart` — treat this as the stand-in for a future per-tenant configuration endpoint, not a place for one-off magic numbers.
- **Testing discipline**: unit-test controllers, repositories, and models (logic) as they're added; don't write widget tests for pure UI — verify screens by running the app.
