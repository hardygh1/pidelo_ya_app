import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/customer.dart';

/// Holds the customer identity collected during onboarding (phone + name),
/// in memory for the duration of the kiosk session -- no API is called
/// for the phone step; the name step simulates a "save customer" call via
/// [CustomerRepository].
class CustomerController extends Notifier<Customer?> {
  @override
  Customer? build() => null;

  void setPhone(String phone) {
    state = Customer(phone: phone, name: state?.name ?? '');
  }

  Future<void> submitName(String name) async {
    final repository = ref.read(customerRepositoryProvider);
    final updated = Customer(phone: state?.phone ?? '', name: name);
    state = await repository.saveCustomer(updated);
  }

  void reset() => state = null;
}

final customerControllerProvider = NotifierProvider<CustomerController, Customer?>(
  CustomerController.new,
);

/// True once the customer has completed onboarding (both phone and name).
final isCustomerIdentifiedProvider = Provider<bool>((ref) {
  final customer = ref.watch(customerControllerProvider);
  return customer != null && customer.phone.isNotEmpty && customer.name.isNotEmpty;
});
