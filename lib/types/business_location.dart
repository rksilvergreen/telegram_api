part of '../telegram_api.dart';

/// Contains information about the location of a Telegram Business account.
@JsonSerializable()
class BusinessLocation {
  /// Address of the business
  final String address;

  /// Optional. Location of the business
  final Location? location;

  /// Constructs a [BusinessLocation] instance.
  const BusinessLocation({required this.address, this.location});

  /// Creates a [BusinessLocation] instance from a JSON map.
  factory BusinessLocation.fromJson(Map<String, dynamic> json) => _$BusinessLocationFromJson(json);

  /// Converts a [BusinessLocation] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessLocationToJson(this);
}
