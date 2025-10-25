part of '../telegram_api.dart';

/// This object represents the scope to which bot commands are applied. Currently, the following 7 scopes are supported: - BotCommandScopeDefault - BotCommandScopeAllPrivateChats - BotCommandScopeAllGroupChats - BotCommandScopeAllChatAdministrators - BotCommandScopeChat - BotCommandScopeChatAdministrators - BotCommandScopeChatMember
@JsonSerializable()
class BotCommandScope {
  /// Constructs a [BotCommandScope] instance.
  const BotCommandScope();

  /// Creates a [BotCommandScope] instance from a JSON map.
  factory BotCommandScope.fromJson(Map<String, dynamic> json) => _$BotCommandScopeFromJson(json);

  /// Converts a [BotCommandScope] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BotCommandScopeToJson(this);
}
