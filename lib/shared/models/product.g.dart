// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: json['id'] as String,
  categoryId: json['categoryId'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  price: (json['price'] as num).toDouble(),
  imageUrl: json['imageUrl'] as String,
  extras: (json['extras'] as List<dynamic>)
      .map((e) => Extra.fromJson(e as Map<String, dynamic>))
      .toList(),
  status:
      $enumDecodeNullable(_$ProductStatusEnumMap, json['status']) ??
      ProductStatus.available,
  isPopular: json['isPopular'] as bool? ?? false,
  isNew: json['isNew'] as bool? ?? false,
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'categoryId': instance.categoryId,
  'name': instance.name,
  'description': instance.description,
  'price': instance.price,
  'imageUrl': instance.imageUrl,
  'extras': instance.extras,
  'status': _$ProductStatusEnumMap[instance.status]!,
  'isPopular': instance.isPopular,
  'isNew': instance.isNew,
};

const _$ProductStatusEnumMap = {
  ProductStatus.available: 'available',
  ProductStatus.soldOut: 'soldOut',
};
