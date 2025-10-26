part of '../telegram_api.dart';

/// The background is a freeform gradient that rotates after every message in the chat.
@JsonSerializable()
class BackgroundFillFreeformGradient extends BackgroundFill {
  /// Type of the background fill, always "freeform_gradient"
  final String type;

  /// A list of the 3 or 4 base colors that are used to generate the freeform gradient in the RGB24 format
  final List<int> colors;

  /// Constructs a [BackgroundFillFreeformGradient] instance.
  const BackgroundFillFreeformGradient({required this.colors}) : type = 'freeform_gradient';

  /// Creates a [BackgroundFillFreeformGradient] instance from a JSON map.
  factory BackgroundFillFreeformGradient.fromJson(Map<String, dynamic> json) =>
      _$BackgroundFillFreeformGradientFromJson(json);

  /// Converts a [BackgroundFillFreeformGradient] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BackgroundFillFreeformGradientToJson(this);
}
