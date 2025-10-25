part of '../telegram_api.dart';

/// Describes the physical address of a location.
@JsonSerializable()
class LocationAddress {
  /// The two-letter ISO 3166-1 alpha-2 country code of the country where the location is located
  @JsonKey(name: 'country_code')
  final String countryCode;

  /// Optional. State of the location
  final String? state;

  /// Optional. City of the location
  final String? city;

  /// Optional. Street address of the location
  final String? street;

  /// Constructs a [LocationAddress] instance.
  const LocationAddress({required this.countryCode, this.state, this.city, this.street});

  /// Creates a [LocationAddress] instance from a JSON map.
  factory LocationAddress.fromJson(Map<String, dynamic> json) => _$LocationAddressFromJson(json);

  /// Converts a [LocationAddress] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LocationAddressToJson(this);
}
