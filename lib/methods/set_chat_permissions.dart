part of '../telegram_api.dart';

/// Use this method to set default chat permissions for all members. The bot must be an administrator in the group or a supergroup for this to work and must have the can_restrict_members administrator rights. Returns True on success.
@JsonSerializable()
class SetChatPermissions {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// A JSON-serialized object for new default chat permissions
  final ChatPermissions permissions;

  /// Pass True if chat permissions are set independently. Otherwise, the can_send_other_messages and can_add_web_page_previews permissions will imply the can_send_messages, can_send_audios, can_send_documents, can_send_photos, can_send_videos, can_send_video_notes, and can_send_voice_notes permissions; the can_send_polls permission will imply the can_send_messages permission.
  @JsonKey(name: 'use_independent_chat_permissions')
  final bool? useIndependentChatPermissions;

  /// Constructs a [SetChatPermissions] instance.
  const SetChatPermissions({required this.chatId, required this.permissions, this.useIndependentChatPermissions});

  /// Creates a [SetChatPermissions] instance from a JSON map.
  factory SetChatPermissions.fromJson(Map<String, dynamic> json) => _$SetChatPermissionsFromJson(json);

  /// Converts a [SetChatPermissions] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatPermissionsToJson(this);
}
