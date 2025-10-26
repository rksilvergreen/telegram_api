part of '../telegram_api.dart';

/// The background is a gradient fill.
@JsonSerializable()
class BackgroundFillGradient extends BackgroundFill {
  /// Type of the background fill, always "gradient"
  final String type;

  /// Top color of the gradient in the RGB24 format
  @JsonKey(name: 'top_color')
  final int topColor;

  /// Bottom color of the gradient in the RGB24 format
  @JsonKey(name: 'bottom_color')
  final int bottomColor;

  /// Clockwise rotation angle of the background fill in degrees; 0-359
  @JsonKey(name: 'rotation_angle')
  final int rotationAngle;

  /// Constructs a [BackgroundFillGradient] instance.
  const BackgroundFillGradient({required this.topColor, required this.bottomColor, required this.rotationAngle})
    : type = 'gradient';

  /// Creates a [BackgroundFillGradient] instance from a JSON map.
  factory BackgroundFillGradient.fromJson(Map<String, dynamic> json) => _$BackgroundFillGradientFromJson(json);

  /// Converts a [BackgroundFillGradient] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundFillGradientToJson(this);
}
