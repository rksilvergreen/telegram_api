part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering all group and supergroup chat administrators.
@JsonSerializable()
class BotCommandScopeAllChatAdministrators {
  /// Scope type, must be all_chat_administrators
  final String type;

  /// Constructs a [BotCommandScopeAllChatAdministrators] instance.
  const BotCommandScopeAllChatAdministrators({required this.type});

  /// Creates a [BotCommandScopeAllChatAdministrators] instance from a JSON map.
  factory BotCommandScopeAllChatAdministrators.fromJson(Map<String, dynamic> json) =>
      _$BotCommandScopeAllChatAdministratorsFromJson(json);

  /// Converts a [BotCommandScopeAllChatAdministrators] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandScopeAllChatAdministratorsToJson(this);
}
