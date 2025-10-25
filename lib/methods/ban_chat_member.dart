part of '../telegram_api.dart';

/// Use this method to ban a user in a group, a supergroup or a channel. In the case of supergroups and channels, the user will not be able to return to the chat on their own using invite links, etc., unless unbanned first. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class BanChatMember {
  /// Unique identifier for the target group or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Date when the user will be unbanned; Unix time. If user is banned for more than 366 days or less than 30 seconds from the current time they are considered to be banned forever. Applied for supergroups and channels only.
  @JsonKey(name: 'until_date')
  final int? untilDate;

  /// Pass True to delete all messages from the chat for the user that is being removed. If False, the user will be able to see messages in the group that were sent before the user was removed. Always True for supergroups and channels.
  @JsonKey(name: 'revoke_messages')
  final bool? revokeMessages;

  /// Constructs a [BanChatMember] instance.
  const BanChatMember({required this.chatId, required this.userId, this.untilDate, this.revokeMessages});

  /// Creates a [BanChatMember] instance from a JSON map.
  factory BanChatMember.fromJson(Map<String, dynamic> json) => _$BanChatMemberFromJson(json);

  /// Converts a [BanChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BanChatMemberToJson(this);
}
