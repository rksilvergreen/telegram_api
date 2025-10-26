part of '../telegram_api.dart';

/// Represents the scope of bot commands, covering a specific member of a group or supergroup chat.
@JsonSerializable()
class BotCommandScopeChatMember extends BotCommandScope {
  /// Scope type, must be chat_member
  final String type;

  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername). Channel direct messages chats and channel chats aren't supported.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Constructs a [BotCommandScopeChatMember] instance.
  const BotCommandScopeChatMember({ required this.chatId, required this.userId}) : type = 'chat_member';

  /// Creates a [BotCommandScopeChatMember] instance from a JSON map.
  factory BotCommandScopeChatMember.fromJson(Map<String, dynamic> json) => _$BotCommandScopeChatMemberFromJson(json);

  /// Converts a [BotCommandScopeChatMember] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$BotCommandScopeChatMemberToJson(this);
}
