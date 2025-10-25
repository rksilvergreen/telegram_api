part of '../telegram_api.dart';

/// Describes the position of a clickable area within a story.
@JsonSerializable()
class StoryAreaPosition {
  /// The abscissa of the area's center, as a percentage of the media width
  @JsonKey(name: 'x_percentage')
  final double xPercentage;

  /// The ordinate of the area's center, as a percentage of the media height
  @JsonKey(name: 'y_percentage')
  final double yPercentage;

  /// The width of the area's rectangle, as a percentage of the media width
  @JsonKey(name: 'width_percentage')
  final double widthPercentage;

  /// The height of the area's rectangle, as a percentage of the media height
  @JsonKey(name: 'height_percentage')
  final double heightPercentage;

  /// The clockwise rotation angle of the rectangle, in degrees; 0-360
  @JsonKey(name: 'rotation_angle')
  final double rotationAngle;

  /// The radius of the rectangle corner rounding, as a percentage of the media width
  @JsonKey(name: 'corner_radius_percentage')
  final double cornerRadiusPercentage;

  /// Constructs a [StoryAreaPosition] instance.
  const StoryAreaPosition({
    required this.xPercentage,
    required this.yPercentage,
    required this.widthPercentage,
    required this.heightPercentage,
    required this.rotationAngle,
    required this.cornerRadiusPercentage,
  });

  /// Creates a [StoryAreaPosition] instance from a JSON map.
  factory StoryAreaPosition.fromJson(Map<String, dynamic> json) => _$StoryAreaPositionFromJson(json);

  /// Converts a [StoryAreaPosition] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StoryAreaPositionToJson(this);
}
