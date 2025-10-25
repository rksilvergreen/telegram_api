part of '../telegram_api.dart';

/// Use this method to get information about a member of a chat. The method is only guaranteed to work for other users if the bot is an administrator in the chat. Returns a ChatMember object on success.
@JsonSerializable()
class GetChatMember {
  /// Unique identifier for the target chat or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Constructs a [GetChatMember] instance.
  const GetChatMember({required this.chatId, required this.userId});

  /// Creates a [GetChatMember] instance from a JSON map.
  factory GetChatMember.fromJson(Map<String, dynamic> json) => _$GetChatMemberFromJson(json);

  /// Converts a [GetChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetChatMemberToJson(this);
}
