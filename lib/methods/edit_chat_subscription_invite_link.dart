part of '../telegram_api.dart';

/// Use this method to edit a subscription invite link created by the bot. The bot must have the can_invite_users administrator rights. Returns the edited invite link as a ChatInviteLink object.
@JsonSerializable()
class EditChatSubscriptionInviteLink {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// The invite link to edit
  @JsonKey(name: 'invite_link')
  final String inviteLink;

  /// Invite link name; 0-32 characters
  final String? name;

  /// Constructs a [EditChatSubscriptionInviteLink] instance.
  const EditChatSubscriptionInviteLink({required this.chatId, required this.inviteLink, this.name});

  /// Creates a [EditChatSubscriptionInviteLink] instance from a JSON map.
  factory EditChatSubscriptionInviteLink.fromJson(Map<String, dynamic> json) =>
      _$EditChatSubscriptionInviteLinkFromJson(json);

  /// Converts a [EditChatSubscriptionInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditChatSubscriptionInviteLinkToJson(this);
}
