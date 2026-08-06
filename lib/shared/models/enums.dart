/// Availability of a [Product] in the catalog.
enum ProductStatus { available, soldOut }

/// Lifecycle of an [Order] once it has been placed.
enum OrderStatus { pending, preparing, ready, completed }

/// Simulated in-kiosk payment methods.
enum PaymentMethod { nfc, chip, qr }
