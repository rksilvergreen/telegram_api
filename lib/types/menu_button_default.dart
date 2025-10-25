part of '../telegram_api.dart';

/// Describes that no specific value for the menu button was set.
@JsonSerializable()
class MenuButtonDefault {
  /// Type of the button, must be default
  final String type;

  /// Constructs a [MenuButtonDefault] instance.
  const MenuButtonDefault({required this.type});

  /// Creates a [MenuButtonDefault] instance from a JSON map.
  factory MenuButtonDefault.fromJson(Map<String, dynamic> json) => _$MenuButtonDefaultFromJson(json);

  /// Converts a [MenuButtonDefault] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MenuButtonDefaultToJson(this);
}
