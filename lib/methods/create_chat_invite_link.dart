part of '../telegram_api.dart';

/// Use this method to create an additional invite link for a chat. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. The link can be revoked using the method revokeChatInviteLink. Returns the new invite link as ChatInviteLink object.
@JsonSerializable()
class CreateChatInviteLink {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Invite link name; 0-32 characters
  final String? name;

  /// Point in time (Unix timestamp) when the link will expire
  @JsonKey(name: 'expire_date')
  final int? expireDate;

  /// The maximum number of users that can be members of the chat simultaneously after joining the chat via this invite link; 1-99999
  @JsonKey(name: 'member_limit')
  final int? memberLimit;

  /// True, if users joining the chat via the link need to be approved by chat administrators. If True, member_limit can't be specified
  @JsonKey(name: 'creates_join_request')
  final bool? createsJoinRequest;

  /// Constructs a [CreateChatInviteLink] instance.
  const CreateChatInviteLink({
    required this.chatId,
    this.name,
    this.expireDate,
    this.memberLimit,
    this.createsJoinRequest,
  });

  /// Creates a [CreateChatInviteLink] instance from a JSON map.
  factory CreateChatInviteLink.fromJson(Map<String, dynamic> json) => _$CreateChatInviteLinkFromJson(json);

  /// Converts a [CreateChatInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CreateChatInviteLinkToJson(this);
}
