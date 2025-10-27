part of '../telegram_api.dart';

/// This object describes the way a background is filled based on the selected colors. Currently, it can be one of - BackgroundFillSolid - BackgroundFillGradient - BackgroundFillFreeformGradient
abstract class BackgroundFill {
  /// Constructs a [BackgroundFill] instance.
  const BackgroundFill();

  /// Creates a [BackgroundFill] instance from a JSON map.
  factory BackgroundFill.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'solid':
        return BackgroundFillSolid.fromJson(json);
      case 'gradient':
        return BackgroundFillGradient.fromJson(json);
      case 'freeform_gradient':
        return BackgroundFillFreeformGradient.fromJson(json);
      default:
        throw ArgumentError('Unknown BackgroundFill type: ${json['type']}');
    }
  }

  /// Converts a [BackgroundFill] instance to a JSON map.
  Map<String, dynamic> toJson();
}
