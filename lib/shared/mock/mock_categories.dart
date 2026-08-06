import '../models/category.dart';

/// The five menu categories shown on the category-selection screen.
abstract final class MockCategories {
  static const combos = Category(
    id: 'combos',
    name: 'Combos',
    imageUrl:
        'https://images.unsplash.com/photo-1610614819513-58e34989e371?auto=format&fit=crop&w=800&q=80',
    sortOrder: 0,
  );

  static const burgers = Category(
    id: 'burgers',
    name: 'Hamburguesas',
    imageUrl:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80',
    sortOrder: 1,
  );

  static const chicken = Category(
    id: 'chicken',
    name: 'Pollo',
    imageUrl:
        'https://images.unsplash.com/photo-1562967914-608f82629710?auto=format&fit=crop&w=800&q=80',
    sortOrder: 2,
  );

  static const drinks = Category(
    id: 'drinks',
    name: 'Bebidas',
    imageUrl:
        'https://images.unsplash.com/photo-1554866585-cd94860890b7?auto=format&fit=crop&w=800&q=80',
    sortOrder: 3,
  );

  static const desserts = Category(
    id: 'desserts',
    name: 'Postres',
    imageUrl:
        'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80',
    sortOrder: 4,
  );

  static const List<Category> all = [combos, burgers, chicken, drinks, desserts];
}
