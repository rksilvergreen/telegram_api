part of '../telegram_api.dart';

/// This object describes the type of a background. Currently, it can be one of - BackgroundTypeFill - BackgroundTypeWallpaper - BackgroundTypePattern - BackgroundTypeChatTheme
abstract class BackgroundType {
  /// Constructs a [BackgroundType] instance.
  const BackgroundType();

  /// Creates a [BackgroundType] instance from a JSON map.
  factory BackgroundType.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'fill':
        return BackgroundTypeFill.fromJson(json);
      case 'wallpaper':
        return BackgroundTypeWallpaper.fromJson(json);
      case 'pattern':
        return BackgroundTypePattern.fromJson(json);
      case 'chat_theme':
        return BackgroundTypeChatTheme.fromJson(json);
      default:
        throw ArgumentError('Unknown BackgroundType type: ${json['type']}');
    }
  }

  /// Converts a [BackgroundType] instance to a JSON map.
  Map<String, dynamic> toJson();
}
