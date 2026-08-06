// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartItem _$CartItemFromJson(Map<String, dynamic> json) => _CartItem(
  id: json['id'] as String,
  product: Product.fromJson(json['product'] as Map<String, dynamic>),
  selectedExtras: (json['selectedExtras'] as List<dynamic>)
      .map((e) => Extra.fromJson(e as Map<String, dynamic>))
      .toList(),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$CartItemToJson(_CartItem instance) => <String, dynamic>{
  'id': instance.id,
  'product': instance.product,
  'selectedExtras': instance.selectedExtras,
  'quantity': instance.quantity,
};
