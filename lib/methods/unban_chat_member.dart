part of '../telegram_api.dart';

/// Use this method to unban a previously banned user in a supergroup or channel. The user will not return to the group or channel automatically, but will be able to join via link, etc. The bot must be an administrator for this to work. By default, this method guarantees that after the call the user is not a member of the chat, but will be able to join it. So if the user is a member of the chat they will also be removed from the chat. If you don't want this, use the parameter only_if_banned. Returns True on success.
@JsonSerializable()
class UnbanChatMember {
  /// Unique identifier for the target group or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Do nothing if the user is not banned
  @JsonKey(name: 'only_if_banned')
  final bool? onlyIfBanned;

  /// Constructs a [UnbanChatMember] instance.
  const UnbanChatMember({required this.chatId, required this.userId, this.onlyIfBanned});

  /// Creates a [UnbanChatMember] instance from a JSON map.
  factory UnbanChatMember.fromJson(Map<String, dynamic> json) => _$UnbanChatMemberFromJson(json);

  /// Converts a [UnbanChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnbanChatMemberToJson(this);
}
