part of '../telegram_api.dart';

/// This object represents a shipping address.
@JsonSerializable()
class ShippingAddress {
  /// Two-letter ISO 3166-1 alpha-2 country code
  @JsonKey(name: 'country_code')
  final String countryCode;

  /// State, if applicable
  final String state;

  /// City
  final String city;

  /// First line for the address
  @JsonKey(name: 'street_line1')
  final String streetLine1;

  /// Second line for the address
  @JsonKey(name: 'street_line2')
  final String streetLine2;

  /// Address post code
  @JsonKey(name: 'post_code')
  final String postCode;

  /// Constructs a [ShippingAddress] instance.
  const ShippingAddress({
    required this.countryCode,
    required this.state,
    required this.city,
    required this.streetLine1,
    required this.streetLine2,
    required this.postCode,
  });

  /// Creates a [ShippingAddress] instance from a JSON map.
  factory ShippingAddress.fromJson(Map<String, dynamic> json) => _$ShippingAddressFromJson(json);

  /// Converts a [ShippingAddress] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ShippingAddressToJson(this);
}
