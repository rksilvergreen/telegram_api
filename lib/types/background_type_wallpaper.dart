part of '../telegram_api.dart';

/// The background is a wallpaper in the JPEG format.
@JsonSerializable()
class BackgroundTypeWallpaper extends BackgroundType {
  /// Type of the background, always "wallpaper"
  final String type;

  /// Document with the wallpaper
  final Document document;

  /// Dimming of the background in dark themes, as a percentage; 0-100
  @JsonKey(name: 'dark_theme_dimming')
  final int darkThemeDimming;

  /// Optional. True, if the wallpaper is downscaled to fit in a 450x450 square and then box-blurred with radius 12
  @JsonKey(name: 'is_blurred')
  final bool? isBlurred;

  /// Optional. True, if the background moves slightly when the device is tilted
  @JsonKey(name: 'is_moving')
  final bool? isMoving;

  /// Constructs a [BackgroundTypeWallpaper] instance.
  const BackgroundTypeWallpaper({required this.document, required this.darkThemeDimming, this.isBlurred, this.isMoving})
    : type = 'wallpaper';

  /// Creates a [BackgroundTypeWallpaper] instance from a JSON map.
  factory BackgroundTypeWallpaper.fromJson(Map<String, dynamic> json) => _$BackgroundTypeWallpaperFromJson(json);

  /// Converts a [BackgroundTypeWallpaper] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundTypeWallpaperToJson(this);
}
