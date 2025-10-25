part of '../telegram_api.dart';

/// Use this method to edit a non-primary invite link created by the bot. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns the edited invite link as a ChatInviteLink object.
@JsonSerializable()
class EditChatInviteLink {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// The invite link to edit
  @JsonKey(name: 'invite_link')
  final String inviteLink;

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

  /// Constructs a [EditChatInviteLink] instance.
  const EditChatInviteLink({
    required this.chatId,
    required this.inviteLink,
    this.name,
    this.expireDate,
    this.memberLimit,
    this.createsJoinRequest,
  });

  /// Creates a [EditChatInviteLink] instance from a JSON map.
  factory EditChatInviteLink.fromJson(Map<String, dynamic> json) => _$EditChatInviteLinkFromJson(json);

  /// Converts a [EditChatInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditChatInviteLinkToJson(this);
}
