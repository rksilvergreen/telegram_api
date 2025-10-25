part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering all administrators of a specific group or supergroup chat.
@JsonSerializable()
class BotCommandScopeChatAdministrators {
  /// Scope type, must be chat_administrators
  final String type;

  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername). Channel direct messages chats and channel chats aren't supported.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [BotCommandScopeChatAdministrators] instance.
  const BotCommandScopeChatAdministrators({required this.type, required this.chatId});

  /// Creates a [BotCommandScopeChatAdministrators] instance from a JSON map.
  factory BotCommandScopeChatAdministrators.fromJson(Map<String, dynamic> json) =>
      _$BotCommandScopeChatAdministratorsFromJson(json);

  /// Converts a [BotCommandScopeChatAdministrators] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandScopeChatAdministratorsToJson(this);
}
