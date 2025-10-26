part of '../telegram_api.dart';

/// Describes a story area pointing to a location. Currently, a story can have up to 10 location areas.
@JsonSerializable()
class StoryAreaTypeLocation extends StoryAreaType {
  /// Type of the area, always "location"
  final String type;

  /// Location latitude in degrees
  final double latitude;

  /// Location longitude in degrees
  final double longitude;

  /// Optional. Address of the location
  final LocationAddress? address;

  /// Constructs a [StoryAreaTypeLocation] instance.
  const StoryAreaTypeLocation({ required this.latitude, required this.longitude, this.address}) : type = 'location';

  /// Creates a [StoryAreaTypeLocation] instance from a JSON map.
  factory StoryAreaTypeLocation.fromJson(Map<String, dynamic> json) => _$StoryAreaTypeLocationFromJson(json);

  /// Converts a [StoryAreaTypeLocation] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$StoryAreaTypeLocationToJson(this);
}
