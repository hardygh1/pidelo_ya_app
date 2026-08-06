import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

/// A menu category shown on the category-selection screen
/// (Combos, Hamburguesas, Pollo, Bebidas, Postres).
@freezed
abstract class Category with _$Category {
  const factory Category({
    required String id,
    required String name,
    required String imageUrl,
    required int sortOrder,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
}
