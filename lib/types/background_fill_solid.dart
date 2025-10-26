part of '../telegram_api.dart';

/// The background is filled using the selected color.
@JsonSerializable()
class BackgroundFillSolid extends BackgroundFill {
  /// Type of the background fill, always "solid"
  final String type;

  /// The color of the background fill in the RGB24 format
  final int color;

  /// Constructs a [BackgroundFillSolid] instance.
  const BackgroundFillSolid({required this.color}) : type = 'solid';

  /// Creates a [BackgroundFillSolid] instance from a JSON map.
  factory BackgroundFillSolid.fromJson(Map<String, dynamic> json) => _$BackgroundFillSolidFromJson(json);

  /// Converts a [BackgroundFillSolid] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundFillSolidToJson(this);
}
