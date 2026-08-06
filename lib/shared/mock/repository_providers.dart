import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/catalog_repository.dart';
import '../repositories/checkout_repository.dart';
import '../repositories/customer_repository.dart';
import '../repositories/order_repository.dart';
import 'catalog_repository_mock.dart';
import 'checkout_repository_mock.dart';
import 'customer_repository_mock.dart';
import 'order_repository_mock.dart';

/// The single place that wires a concrete repository implementation to its
/// abstract contract. **This is the only place to touch when a real
/// backend exists**: replace the `XRepositoryMock()` instance with an
/// `XRepositoryRest()` (or similar) that implements the same abstract
/// class -- every controller/screen keeps working unchanged because they
/// only ever depend on the abstract type.
final catalogRepositoryProvider = Provider<CatalogRepository>((ref) => CatalogRepositoryMock());

final customerRepositoryProvider = Provider<CustomerRepository>((ref) => CustomerRepositoryMock());

final checkoutRepositoryProvider = Provider<CheckoutRepository>((ref) => CheckoutRepositoryMock());

final orderRepositoryProvider = Provider<OrderRepository>((ref) => OrderRepositoryMock());
