part of '../telegram_api.dart';

/// This object describes the colors of the backdrop of a unique gift.
@JsonSerializable()
class UniqueGiftBackdropColors {
  /// The color in the center of the backdrop in RGB format
  @JsonKey(name: 'center_color')
  final int centerColor;

  /// The color on the edges of the backdrop in RGB format
  @JsonKey(name: 'edge_color')
  final int edgeColor;

  /// The color to be applied to the symbol in RGB format
  @JsonKey(name: 'symbol_color')
  final int symbolColor;

  /// The color for the text on the backdrop in RGB format
  @JsonKey(name: 'text_color')
  final int textColor;

  /// Constructs a [UniqueGiftBackdropColors] instance.
  const UniqueGiftBackdropColors({
    required this.centerColor,
    required this.edgeColor,
    required this.symbolColor,
    required this.textColor,
  });

  /// Creates a [UniqueGiftBackdropColors] instance from a JSON map.
  factory UniqueGiftBackdropColors.fromJson(Map<String, dynamic> json) => _$UniqueGiftBackdropColorsFromJson(json);

  /// Converts a [UniqueGiftBackdropColors] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftBackdropColorsToJson(this);
}
