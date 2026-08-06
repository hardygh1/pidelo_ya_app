import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer.freezed.dart';
part 'customer.g.dart';

/// The identifying info collected during onboarding (phone + name screens),
/// kept in memory for the duration of the kiosk session.
@freezed
abstract class Customer with _$Customer {
  const factory Customer({
    required String phone,
    required String name,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
}
