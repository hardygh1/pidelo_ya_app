import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'extra.dart';

part 'product.freezed.dart';
part 'product.g.dart';

/// A sellable menu item belonging to a [Category], with its list of
/// available [Extra]s.
@freezed
abstract class Product with _$Product {
  const factory Product({
    required String id,
    required String categoryId,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required List<Extra> extras,
    @Default(ProductStatus.available) ProductStatus status,
    @Default(false) bool isPopular,
    @Default(false) bool isNew,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}
