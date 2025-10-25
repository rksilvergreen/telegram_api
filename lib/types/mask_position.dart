part of '../telegram_api.dart';

/// This object describes the position on faces where a mask should be placed by default.
@JsonSerializable()
class MaskPosition {
  /// The part of the face relative to which the mask should be placed. One of "forehead", "eyes", "mouth", or "chin".
  final String point;

  /// Shift by X-axis measured in widths of the mask scaled to the face size, from left to right. For example, choosing -1.0 will place mask just to the left of the default mask position.
  @JsonKey(name: 'x_shift')
  final double xShift;

  /// Shift by Y-axis measured in heights of the mask scaled to the face size, from top to bottom. For example, 1.0 will place the mask just below the default mask position.
  @JsonKey(name: 'y_shift')
  final double yShift;

  /// Mask scaling coefficient. For example, 2.0 means double size.
  final double scale;

  /// Constructs a [MaskPosition] instance.
  const MaskPosition({required this.point, required this.xShift, required this.yShift, required this.scale});

  /// Creates a [MaskPosition] instance from a JSON map.
  factory MaskPosition.fromJson(Map<String, dynamic> json) => _$MaskPositionFromJson(json);

  /// Converts a [MaskPosition] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MaskPositionToJson(this);
}
