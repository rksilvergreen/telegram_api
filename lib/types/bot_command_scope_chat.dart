part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering a specific chat.
@JsonSerializable()
class BotCommandScopeChat {
  /// Scope type, must be chat
  final String type;

  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername). Channel direct messages chats and channel chats aren't supported.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [BotCommandScopeChat] instance.
  const BotCommandScopeChat({required this.type, required this.chatId});

  /// Creates a [BotCommandScopeChat] instance from a JSON map.
  factory BotCommandScopeChat.fromJson(Map<String, dynamic> json) => _$BotCommandScopeChatFromJson(json);

  /// Converts a [BotCommandScopeChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandScopeChatToJson(this);
}
