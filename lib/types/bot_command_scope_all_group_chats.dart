part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering all group and supergroup chats.
@JsonSerializable()
class BotCommandScopeAllGroupChats {
  /// Scope type, must be all_group_chats
  final String type;

  /// Constructs a [BotCommandScopeAllGroupChats] instance.
  const BotCommandScopeAllGroupChats({required this.type});

  /// Creates a [BotCommandScopeAllGroupChats] instance from a JSON map.
  factory BotCommandScopeAllGroupChats.fromJson(Map<String, dynamic> json) =>
      _$BotCommandScopeAllGroupChatsFromJson(json);

  /// Converts a [BotCommandScopeAllGroupChats] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandScopeAllGroupChatsToJson(this);
}
