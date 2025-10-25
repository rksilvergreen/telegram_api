part of '../telegram_api.dart';

/// This object represents a point on the map.
@JsonSerializable()
class Location {
  /// Latitude as defined by the sender
  final double latitude;

  /// Longitude as defined by the sender
  final double longitude;

  /// Optional. The radius of uncertainty for the location, measured in meters; 0-1500
  @JsonKey(name: 'horizontal_accuracy')
  final double? horizontalAccuracy;

  /// Optional. Time relative to the message sending date, during which the location can be updated; in seconds. For active live locations only.
  @JsonKey(name: 'live_period')
  final int? livePeriod;

  /// Optional. The direction in which user is moving, in degrees; 1-360. For active live locations only.
  final int? heading;

  /// Optional. The maximum distance for proximity alerts about approaching another chat member, in meters. For sent live locations only.
  @JsonKey(name: 'proximity_alert_radius')
  final int? proximityAlertRadius;

  /// Constructs a [Location] instance.
  const Location({
    required this.latitude,
    required this.longitude,
    this.horizontalAccuracy,
    this.livePeriod,
    this.heading,
    this.proximityAlertRadius,
  });

  /// Creates a [Location] instance from a JSON map.
  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);

  /// Converts a [Location] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
