part of '../telegram_api.dart';

/// Use this method to revoke an invite link created by the bot. If the primary link is revoked, a new link is automatically generated. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns the revoked invite link as ChatInviteLink object.
@JsonSerializable()
class RevokeChatInviteLink {
  /// Unique identifier of the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// The invite link to revoke
  @JsonKey(name: 'invite_link')
  final String inviteLink;

  /// Constructs a [RevokeChatInviteLink] instance.
  const RevokeChatInviteLink({required this.chatId, required this.inviteLink});

  /// Creates a [RevokeChatInviteLink] instance from a JSON map.
  factory RevokeChatInviteLink.fromJson(Map<String, dynamic> json) => _$RevokeChatInviteLinkFromJson(json);

  /// Converts a [RevokeChatInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RevokeChatInviteLinkToJson(this);
}
