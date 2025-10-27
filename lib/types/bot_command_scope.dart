part of '../telegram_api.dart';

/// This object represents the scope to which bot commands are applied. Currently, the following 7 scopes are supported: - BotCommandScopeDefault - BotCommandScopeAllPrivateChats - BotCommandScopeAllGroupChats - BotCommandScopeAllChatAdministrators - BotCommandScopeChat - BotCommandScopeChatAdministrators - BotCommandScopeChatMember
abstract class BotCommandScope {
  /// Constructs a [BotCommandScope] instance.
  const BotCommandScope();

  /// Creates a [BotCommandScope] instance from a JSON map.
  factory BotCommandScope.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'default':
        return BotCommandScopeDefault.fromJson(json);
      case 'all_private_chats':
        return BotCommandScopeAllPrivateChats.fromJson(json);
      case 'all_group_chats':
        return BotCommandScopeAllGroupChats.fromJson(json);
      case 'all_chat_administrators':
        return BotCommandScopeAllChatAdministrators.fromJson(json);
      case 'chat':
        return BotCommandScopeChat.fromJson(json);
      case 'chat_administrators':
        return BotCommandScopeChatAdministrators.fromJson(json);
      case 'chat_member':
        return BotCommandScopeChatMember.fromJson(json);
      default:
        throw ArgumentError('Unknown BotCommandScope type: ${json["type"]}');
    }
  }

  /// Converts a [BotCommandScope] instance to a JSON map.
  Map<String, dynamic> toJson();
}
