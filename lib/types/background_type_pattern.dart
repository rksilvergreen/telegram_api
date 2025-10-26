part of '../telegram_api.dart';

/// The background is a .PNG or .TGV (gzipped subset of SVG with MIME type "application/x-tgwallpattern") pattern to be combined with the background fill chosen by the user.
@JsonSerializable()
class BackgroundTypePattern {
  /// Type of the background, always "pattern"
  final String type;

  /// Document with the pattern
  final Document document;

  /// The background fill that is combined with the pattern
  final BackgroundFill fill;

  /// Intensity of the pattern when it is shown above the filled background; 0-100
  final int intensity;

  /// Optional. True, if the background fill must be applied only to the pattern itself. All other pixels are black in this case. For dark themes only
  @JsonKey(name: 'is_inverted')
  final bool? isInverted;

  /// Optional. True, if the background moves slightly when the device is tilted
  @JsonKey(name: 'is_moving')
  final bool? isMoving;

  /// Constructs a [BackgroundTypePattern] instance.
  const BackgroundTypePattern({
    required this.type,
    required this.document,
    required this.fill,
    required this.intensity,
    this.isInverted,
    this.isMoving,
  });

  /// Creates a [BackgroundTypePattern] instance from a JSON map.
  factory BackgroundTypePattern.fromJson(Map<String, dynamic> json) => _$BackgroundTypePatternFromJson(json);

  /// Converts a [BackgroundTypePattern] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BackgroundTypePatternToJson(this);
}
