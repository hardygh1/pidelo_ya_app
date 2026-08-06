import 'package:flutter_test/flutter_test.dart';
import 'package:pidelo_app/shared/mock/mock_products.dart';
import 'package:pidelo_app/shared/mock/order_repository_mock.dart';
import 'package:pidelo_app/shared/models/cart_item.dart';
import 'package:pidelo_app/shared/models/customer.dart';
import 'package:pidelo_app/shared/models/enums.dart';

void main() {
  group('OrderRepositoryMock', () {
    late OrderRepositoryMock repository;

    setUp(() => repository = OrderRepositoryMock());

    test('createOrder generates a 3-digit order number and preparing status', () async {
      final product = MockProducts.all.first;
      final order = await repository.createOrder(
        customer: const Customer(phone: '987654321', name: 'Bruno'),
        items: [CartItem(id: '1', product: product, selectedExtras: const [], quantity: 1)],
        subtotal: product.price,
        tax: product.price * 0.18,
        total: product.price * 1.18,
        paymentMethod: PaymentMethod.nfc,
      );

      expect(order.number, inInclusiveRange(100, 999));
      expect(order.displayNumber, '#${order.number}');
      expect(order.status, OrderStatus.preparing);
    });

    test('getOrderByNumber finds a previously created order', () async {
      final product = MockProducts.all.first;
      final created = await repository.createOrder(
        customer: const Customer(phone: '987654321', name: 'Bruno'),
        items: [CartItem(id: '1', product: product, selectedExtras: const [], quantity: 1)],
        subtotal: product.price,
        tax: product.price * 0.18,
        total: product.price * 1.18,
        paymentMethod: PaymentMethod.qr,
      );

      final found = await repository.getOrderByNumber(created.number);
      expect(found?.id, created.id);
    });

    test('getOrderByNumber returns null for an order that was never created', () async {
      final found = await repository.getOrderByNumber(1);
      expect(found, isNull);
    });
  });
}
