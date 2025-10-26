part of '../telegram_api.dart';

/// The background is automatically filled based on the selected colors.
@JsonSerializable()
class BackgroundTypeFill {
  /// Type of the background, always "fill"
  final String type;

  /// The background fill
  final BackgroundFill fill;

  /// Dimming of the background in dark themes, as a percentage; 0-100
  @JsonKey(name: 'dark_theme_dimming')
  final int darkThemeDimming;

  /// Constructs a [BackgroundTypeFill] instance.
  const BackgroundTypeFill({required this.type, required this.fill, required this.darkThemeDimming});

  /// Creates a [BackgroundTypeFill] instance from a JSON map.
  factory BackgroundTypeFill.fromJson(Map<String, dynamic> json) => _$BackgroundTypeFillFromJson(json);

  /// Converts a [BackgroundTypeFill] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BackgroundTypeFillToJson(this);
}
