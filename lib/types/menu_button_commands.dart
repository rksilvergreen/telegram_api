part of '../telegram_api.dart';

/// Represents a menu button, which opens the bot's list of commands.
@JsonSerializable()
class MenuButtonCommands {
  /// Type of the button, must be commands
  final String type;

  /// Constructs a [MenuButtonCommands] instance.
  const MenuButtonCommands({required this.type});

  /// Creates a [MenuButtonCommands] instance from a JSON map.
  factory MenuButtonCommands.fromJson(Map<String, dynamic> json) => _$MenuButtonCommandsFromJson(json);

  /// Converts a [MenuButtonCommands] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MenuButtonCommandsToJson(this);
}
