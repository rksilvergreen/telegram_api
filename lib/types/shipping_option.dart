part of '../telegram_api.dart';

/// This object represents one shipping option.
@JsonSerializable()
class ShippingOption {
  /// Shipping option identifier
  final String id;

  /// Option title
  final String title;

  /// List of price portions
  final List<LabeledPrice> prices;

  /// Constructs a [ShippingOption] instance.
  const ShippingOption({required this.id, required this.title, required this.prices});

  /// Creates a [ShippingOption] instance from a JSON map.
  factory ShippingOption.fromJson(Map<String, dynamic> json) => _$ShippingOptionFromJson(json);

  /// Converts a [ShippingOption] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ShippingOptionToJson(this);
}
