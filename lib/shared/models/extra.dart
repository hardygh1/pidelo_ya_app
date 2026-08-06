import 'package:freezed_annotation/freezed_annotation.dart';

part 'extra.freezed.dart';
part 'extra.g.dart';

/// An optional add-on for a [Product] (e.g. "Queso", "Tocino"), with its
/// own incremental price.
@freezed
abstract class Extra with _$Extra {
  const factory Extra({
    required String id,
    required String name,
    required double price,
  }) = _Extra;

  factory Extra.fromJson(Map<String, dynamic> json) => _$ExtraFromJson(json);
}
