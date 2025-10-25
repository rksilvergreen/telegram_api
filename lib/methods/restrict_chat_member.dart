part of '../telegram_api.dart';

/// Use this method to restrict a user in a supergroup. The bot must be an administrator in the supergroup for this to work and must have the appropriate administrator rights. Pass True for all permissions to lift restrictions from a user. Returns True on success.
@JsonSerializable()
class RestrictChatMember {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// A JSON-serialized object for new user permissions
  final ChatPermissions permissions;

  /// Pass True if chat permissions are set independently. Otherwise, the can_send_other_messages and can_add_web_page_previews permissions will imply the can_send_messages, can_send_audios, can_send_documents, can_send_photos, can_send_videos, can_send_video_notes, and can_send_voice_notes permissions; the can_send_polls permission will imply the can_send_messages permission.
  @JsonKey(name: 'use_independent_chat_permissions')
  final bool? useIndependentChatPermissions;

  /// Date when restrictions will be lifted for the user; Unix time. If user is restricted for more than 366 days or less than 30 seconds from the current time, they are considered to be restricted forever
  @JsonKey(name: 'until_date')
  final int? untilDate;

  /// Constructs a [RestrictChatMember] instance.
  const RestrictChatMember({
    required this.chatId,
    required this.userId,
    required this.permissions,
    this.useIndependentChatPermissions,
    this.untilDate,
  });

  /// Creates a [RestrictChatMember] instance from a JSON map.
  factory RestrictChatMember.fromJson(Map<String, dynamic> json) => _$RestrictChatMemberFromJson(json);

  /// Converts a [RestrictChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RestrictChatMemberToJson(this);
}
