part of '../telegram_api.dart';

/// This object represents the bot's name.
@JsonSerializable()
class BotName {
  /// The bot's name
  final String name;

  /// Constructs a [BotName] instance.
  const BotName({required this.name});

  /// Creates a [BotName] instance from a JSON map.
  factory BotName.fromJson(Map<String, dynamic> json) => _$BotNameFromJson(json);

  /// Converts a [BotName] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotNameToJson(this);
}
