import '../models/enums.dart';
import '../models/product.dart';
import 'mock_extras.dart';

/// The full mock catalog. Pricing and copy for the burger lineup mirrors
/// the approved prototype (`pidelo_ya.png`) exactly.
abstract final class MockProducts {
  static const List<Product> all = [
    // Combos
    Product(
      id: 'combo_classic',
      categoryId: 'combos',
      name: 'Combo Clásico',
      description: 'Hamburguesa clásica + papas + bebida.',
      price: 25.90,
      imageUrl:
          'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
      isPopular: true,
    ),
    Product(
      id: 'combo_double',
      categoryId: 'combos',
      name: 'Combo Doble Smash',
      description: 'Doble Smash + papas grandes + bebida.',
      price: 32.90,
      imageUrl:
          'https://images.unsplash.com/photo-1571997478779-2adcbbe9ab2f?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
    ),
    Product(
      id: 'combo_chicken',
      categoryId: 'combos',
      name: 'Combo Pollo Crispy',
      description: 'Pollo Crispy + papas + bebida.',
      price: 26.90,
      imageUrl:
          'https://images.unsplash.com/photo-1606755962773-d324e0a13086?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
      isNew: true,
    ),
    Product(
      id: 'combo_family',
      categoryId: 'combos',
      name: 'Combo Familiar',
      description: '4 hamburguesas + 2 papas grandes + 4 bebidas.',
      price: 69.90,
      imageUrl:
          'https://images.unsplash.com/photo-1552566626-52f8b828add9?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),

    // Hamburguesas
    Product(
      id: 'burger_classic',
      categoryId: 'burgers',
      name: 'Clásica',
      description: 'Carne 100% de res, lechuga, tomate, cebolla y nuestra salsa especial.',
      price: 18.90,
      imageUrl:
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
    ),
    Product(
      id: 'burger_cheddar_bacon',
      categoryId: 'burgers',
      name: 'Cheddar Bacon',
      description: 'Carne 100% de res, cheddar, tocino, lechuga y salsa BBQ.',
      price: 21.90,
      imageUrl:
          'https://images.unsplash.com/photo-1553979459-d2229ba7433b?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
    ),
    Product(
      id: 'burger_double_smash',
      categoryId: 'burgers',
      name: 'Doble Smash',
      description: 'Doble carne, doble queso, pepinillos, cebolla y salsa especial.',
      price: 24.90,
      imageUrl:
          'https://images.unsplash.com/photo-1521305916504-4a1121188589?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
      isPopular: true,
    ),
    Product(
      id: 'burger_pollo_crispy',
      categoryId: 'burgers',
      name: 'Pollo Crispy',
      description: 'Pollo crispy, lechuga y mayonesa de la casa.',
      price: 19.90,
      imageUrl:
          'https://images.unsplash.com/photo-1606755962773-d324e0a13086?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
    ),
    Product(
      id: 'burger_jalapeno',
      categoryId: 'burgers',
      name: 'Picante Jalapeño',
      description: 'Carne 100% de res, jalapeños, pepper jack y salsa picante.',
      price: 20.90,
      imageUrl:
          'https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
      isNew: true,
    ),
    Product(
      id: 'burger_bbq_deluxe',
      categoryId: 'burgers',
      name: 'BBQ Deluxe',
      description: 'Carne 100% de res, aros de cebolla, cheddar y salsa BBQ.',
      price: 22.90,
      imageUrl:
          'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.burgerExtras,
      status: ProductStatus.soldOut,
    ),

    // Pollo
    Product(
      id: 'chicken_tenders',
      categoryId: 'chicken',
      name: 'Tenders Crispy',
      description: '4 piezas de pollo crispy con salsa a elección.',
      price: 17.90,
      imageUrl:
          'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
      isPopular: true,
    ),
    Product(
      id: 'chicken_wings',
      categoryId: 'chicken',
      name: 'Alitas BBQ',
      description: '6 alitas bañadas en salsa BBQ.',
      price: 19.90,
      imageUrl:
          'https://images.unsplash.com/photo-1569058242567-93de6f36f8e6?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
    ),
    Product(
      id: 'chicken_bucket',
      categoryId: 'chicken',
      name: 'Balde Familiar',
      description: '12 piezas de pollo crispy para compartir.',
      price: 45.90,
      imageUrl:
          'https://images.unsplash.com/photo-1600271886742-f049cd451bba?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
      isNew: true,
    ),
    Product(
      id: 'chicken_strips_combo',
      categoryId: 'chicken',
      name: 'Combo Tenders',
      description: 'Tenders + papas + bebida.',
      price: 22.90,
      imageUrl:
          'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.chickenExtras,
    ),

    // Bebidas
    Product(
      id: 'drink_cola_regular',
      categoryId: 'drinks',
      name: 'Coca Cola Regular',
      description: 'Bebida gaseosa 500ml.',
      price: 5.00,
      imageUrl:
          'https://images.unsplash.com/photo-1554866585-cd94860890b7?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),
    Product(
      id: 'drink_cola_large',
      categoryId: 'drinks',
      name: 'Coca Cola Grande',
      description: 'Bebida gaseosa 1L.',
      price: 7.50,
      imageUrl:
          'https://images.unsplash.com/photo-1581636625402-29b2a704ef13?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),
    Product(
      id: 'drink_lemonade',
      categoryId: 'drinks',
      name: 'Limonada Frozen',
      description: 'Limonada natural frappe.',
      price: 8.90,
      imageUrl:
          'https://images.unsplash.com/photo-1552767059-ce182ead6c1b?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
      isPopular: true,
    ),
    Product(
      id: 'drink_milkshake',
      categoryId: 'drinks',
      name: 'Milkshake de Fresa',
      description: 'Batido cremoso de fresa.',
      price: 10.90,
      imageUrl:
          'https://images.unsplash.com/photo-1572490122747-3968b75cc699?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
      isNew: true,
    ),
    Product(
      id: 'drink_water',
      categoryId: 'drinks',
      name: 'Agua Mineral',
      description: 'Botella 500ml.',
      price: 3.50,
      imageUrl:
          'https://images.unsplash.com/photo-1560023907-5f339617ea30?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),

    // Postres
    Product(
      id: 'dessert_chocolate_cake',
      categoryId: 'desserts',
      name: 'Torta de Chocolate',
      description: 'Porción de torta húmeda de chocolate.',
      price: 9.90,
      imageUrl:
          'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
      isPopular: true,
    ),
    Product(
      id: 'dessert_cupcake',
      categoryId: 'desserts',
      name: 'Cupcake Red Velvet',
      description: 'Cupcake artesanal red velvet.',
      price: 6.90,
      imageUrl:
          'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
      isNew: true,
    ),
    Product(
      id: 'dessert_icecream',
      categoryId: 'desserts',
      name: 'Sundae de Vainilla',
      description: 'Helado de vainilla con topping de chocolate.',
      price: 7.90,
      imageUrl:
          'https://images.unsplash.com/photo-1461009683693-342af2f2d99f?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),
    Product(
      id: 'dessert_cookie',
      categoryId: 'desserts',
      name: 'Cookie Doble Chocolate',
      description: 'Galleta artesanal con chips de chocolate.',
      price: 5.90,
      imageUrl:
          'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=800&q=80',
      extras: MockExtras.none,
    ),
  ];

  static List<Product> byCategory(String categoryId) =>
      all.where((product) => product.categoryId == categoryId).toList();

  static List<Product> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return const [];
    return all
        .where((product) =>
            product.name.toLowerCase().contains(normalized) ||
            product.description.toLowerCase().contains(normalized))
        .toList();
  }
}
