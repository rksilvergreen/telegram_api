part of '../telegram_api.dart';

/// This object represents a bot command.
@JsonSerializable()
class BotCommand {
  /// Text of the command; 1-32 characters. Can contain only lowercase English letters, digits and underscores.
  final String command;

  /// Description of the command; 1-256 characters.
  final String description;

  /// Constructs a [BotCommand] instance.
  const BotCommand({required this.command, required this.description});

  /// Creates a [BotCommand] instance from a JSON map.
  factory BotCommand.fromJson(Map<String, dynamic> json) => _$BotCommandFromJson(json);

  /// Converts a [BotCommand] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandToJson(this);
}
