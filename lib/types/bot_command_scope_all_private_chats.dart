part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering all private chats.
@JsonSerializable()
class BotCommandScopeAllPrivateChats extends BotCommandScope {
  /// Scope type, must be all_private_chats
  final String type;

  /// Constructs a [BotCommandScopeAllPrivateChats] instance.
  const BotCommandScopeAllPrivateChats() : type = 'all_private_chats';

  /// Creates a [BotCommandScopeAllPrivateChats] instance from a JSON map.
  factory BotCommandScopeAllPrivateChats.fromJson(Map<String, dynamic> json) =>
      _$BotCommandScopeAllPrivateChatsFromJson(json);

  /// Converts a [BotCommandScopeAllPrivateChats] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BotCommandScopeAllPrivateChatsToJson(this);
}
