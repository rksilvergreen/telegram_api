part of '../telegram_api.dart';

/// This object describes the type of a background. Currently, it can be one of - BackgroundTypeFill - BackgroundTypeWallpaper - BackgroundTypePattern - BackgroundTypeChatTheme
@JsonSerializable()
class BackgroundType {
  /// Constructs a [BackgroundType] instance.
  const BackgroundType();

  /// Creates a [BackgroundType] instance from a JSON map.
  factory BackgroundType.fromJson(Map<String, dynamic> json) => _$BackgroundTypeFromJson(json);

  /// Converts a [BackgroundType] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BackgroundTypeToJson(this);
}
