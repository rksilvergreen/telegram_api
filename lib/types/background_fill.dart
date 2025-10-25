part of '../telegram_api.dart';

/// This object describes the way a background is filled based on the selected colors. Currently, it can be one of - BackgroundFillSolid - BackgroundFillGradient - BackgroundFillFreeformGradient
@JsonSerializable()
class BackgroundFill {
  /// Constructs a [BackgroundFill] instance.
  const BackgroundFill();

  /// Creates a [BackgroundFill] instance from a JSON map.
  factory BackgroundFill.fromJson(Map<String, dynamic> json) => _$BackgroundFillFromJson(json);

  /// Converts a [BackgroundFill] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BackgroundFillToJson(this);
}
