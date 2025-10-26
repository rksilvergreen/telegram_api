part of '../telegram_api.dart';

/// The background is automatically filled based on the selected colors.
@JsonSerializable()
class BackgroundTypeFill extends BackgroundType {
  /// Type of the background, always "fill"
  final String type;

  /// The background fill
  final BackgroundFill fill;

  /// Dimming of the background in dark themes, as a percentage; 0-100
  @JsonKey(name: 'dark_theme_dimming')
  final int darkThemeDimming;

  /// Constructs a [BackgroundTypeFill] instance.
  const BackgroundTypeFill({required this.fill, required this.darkThemeDimming}) : type = 'fill';

  /// Creates a [BackgroundTypeFill] instance from a JSON map.
  factory BackgroundTypeFill.fromJson(Map<String, dynamic> json) => _$BackgroundTypeFillFromJson(json);

  /// Converts a [BackgroundTypeFill] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundTypeFillToJson(this);
}
