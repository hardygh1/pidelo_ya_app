import '../models/customer.dart';

/// Persists the customer info collected during onboarding. The mock
/// implementation just echoes the value back after a simulated delay,
/// standing in for what would otherwise be a "create/identify customer"
/// API call.
abstract class CustomerRepository {
  Future<Customer> saveCustomer(Customer customer);
}
