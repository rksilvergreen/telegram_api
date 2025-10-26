part of '../telegram_api.dart';

/// Describes that no specific value for the menu button was set.
@JsonSerializable()
class MenuButtonDefault extends MenuButton {
  /// Type of the button, must be default
  final String type;

  /// Constructs a [MenuButtonDefault] instance.
  const MenuButtonDefault() : type = 'default';

  /// Creates a [MenuButtonDefault] instance from a JSON map.
  factory MenuButtonDefault.fromJson(Map<String, dynamic> json) => _$MenuButtonDefaultFromJson(json);

  /// Converts a [MenuButtonDefault] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$MenuButtonDefaultToJson(this);
}
