part of '../telegram_api.dart';

/// Represents the content of a location message to be sent as the result of an inline query.
@JsonSerializable()
class InputLocationMessageContent extends InputMessageContent {
  /// Latitude of the location in degrees
  final double latitude;

  /// Longitude of the location in degrees
  final double longitude;

  /// Optional. The radius of uncertainty for the location, measured in meters; 0-1500
  @JsonKey(name: 'horizontal_accuracy')
  final double? horizontalAccuracy;

  /// Optional. Period in seconds during which the location can be updated, should be between 60 and 86400, or 0x7FFFFFFF for live locations that can be edited indefinitely.
  @JsonKey(name: 'live_period')
  final int? livePeriod;

  /// Optional. For live locations, a direction in which the user is moving, in degrees. Must be between 1 and 360 if specified.
  final int? heading;

  /// Optional. For live locations, a maximum distance for proximity alerts about approaching another chat member, in meters. Must be between 1 and 100000 if specified.
  @JsonKey(name: 'proximity_alert_radius')
  final int? proximityAlertRadius;

  /// Constructs a [InputLocationMessageContent] instance.
  const InputLocationMessageContent({
    required this.latitude,
    required this.longitude,
    this.horizontalAccuracy,
    this.livePeriod,
    this.heading,
    this.proximityAlertRadius,
  });

  /// Creates a [InputLocationMessageContent] instance from a JSON map.
  factory InputLocationMessageContent.fromJson(Map<String, dynamic> json) =>
      _$InputLocationMessageContentFromJson(json);

  /// Converts a [InputLocationMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputLocationMessageContentToJson(this);
}
