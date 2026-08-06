import '../models/extra.dart';

/// Shared pool of add-ons that products reference by id.
abstract final class MockExtras {
  static const cheese = Extra(id: 'extra_cheese', name: 'Queso', price: 2.00);
  static const bacon = Extra(id: 'extra_bacon', name: 'Tocino', price: 3.00);
  static const extraMeat = Extra(id: 'extra_meat', name: 'Extra Carne', price: 4.00);
  static const caramelizedOnion =
      Extra(id: 'extra_onion', name: 'Cebolla Caramelizada', price: 1.50);
  static const sauce = Extra(id: 'extra_sauce', name: 'Salsas', price: 1.00);

  static const List<Extra> all = [cheese, bacon, extraMeat, caramelizedOnion, sauce];

  static const List<Extra> burgerExtras = [cheese, bacon, extraMeat, caramelizedOnion, sauce];
  static const List<Extra> chickenExtras = [cheese, sauce];
  static const List<Extra> none = [];
}
