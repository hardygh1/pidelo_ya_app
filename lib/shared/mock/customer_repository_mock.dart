import '../models/customer.dart';
import '../repositories/customer_repository.dart';

/// [CustomerRepository] mock: simulates an "identify/create customer" API
/// call, but there is no real persistence -- the returned [Customer] is
/// simply echoed back after a delay.
class CustomerRepositoryMock implements CustomerRepository {
  static const _networkDelay = Duration(milliseconds: 400);

  @override
  Future<Customer> saveCustomer(Customer customer) async {
    await Future.delayed(_networkDelay);
    return customer;
  }
}
