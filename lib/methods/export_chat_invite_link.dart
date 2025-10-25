part of '../telegram_api.dart';

/// Use this method to generate a new primary invite link for a chat; any previously generated primary link is revoked. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns the new invite link as String on success.
@JsonSerializable()
class ExportChatInviteLink {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [ExportChatInviteLink] instance.
  const ExportChatInviteLink({required this.chatId});

  /// Creates a [ExportChatInviteLink] instance from a JSON map.
  factory ExportChatInviteLink.fromJson(Map<String, dynamic> json) => _$ExportChatInviteLinkFromJson(json);

  /// Converts a [ExportChatInviteLink] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ExportChatInviteLinkToJson(this);
}
