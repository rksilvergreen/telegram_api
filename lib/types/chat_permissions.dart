part of '../telegram_api.dart';

/// Describes actions that a non-administrator user is allowed to take in a chat.
@JsonSerializable()
class ChatPermissions {
  /// Optional. True, if the user is allowed to send text messages, contacts, giveaways, giveaway winners, invoices, locations and venues
  @JsonKey(name: 'can_send_messages')
  final bool? canSendMessages;

  /// Optional. True, if the user is allowed to send audios
  @JsonKey(name: 'can_send_audios')
  final bool? canSendAudios;

  /// Optional. True, if the user is allowed to send documents
  @JsonKey(name: 'can_send_documents')
  final bool? canSendDocuments;

  /// Optional. True, if the user is allowed to send photos
  @JsonKey(name: 'can_send_photos')
  final bool? canSendPhotos;

  /// Optional. True, if the user is allowed to send videos
  @JsonKey(name: 'can_send_videos')
  final bool? canSendVideos;

  /// Optional. True, if the user is allowed to send video notes
  @JsonKey(name: 'can_send_video_notes')
  final bool? canSendVideoNotes;

  /// Optional. True, if the user is allowed to send voice notes
  @JsonKey(name: 'can_send_voice_notes')
  final bool? canSendVoiceNotes;

  /// Optional. True, if the user is allowed to send polls and checklists
  @JsonKey(name: 'can_send_polls')
  final bool? canSendPolls;

  /// Optional. True, if the user is allowed to send animations, games, stickers and use inline bots
  @JsonKey(name: 'can_send_other_messages')
  final bool? canSendOtherMessages;

  /// Optional. True, if the user is allowed to add web page previews to their messages
  @JsonKey(name: 'can_add_web_page_previews')
  final bool? canAddWebPagePreviews;

  /// Optional. True, if the user is allowed to change the chat title, photo and other settings. Ignored in public supergroups
  @JsonKey(name: 'can_change_info')
  final bool? canChangeInfo;

  /// Optional. True, if the user is allowed to invite new users to the chat
  @JsonKey(name: 'can_invite_users')
  final bool? canInviteUsers;

  /// Optional. True, if the user is allowed to pin messages. Ignored in public supergroups
  @JsonKey(name: 'can_pin_messages')
  final bool? canPinMessages;

  /// Optional. True, if the user is allowed to create forum topics. If omitted defaults to the value of can_pin_messages
  @JsonKey(name: 'can_manage_topics')
  final bool? canManageTopics;

  /// Constructs a [ChatPermissions] instance.
  const ChatPermissions({
    this.canSendMessages,
    this.canSendAudios,
    this.canSendDocuments,
    this.canSendPhotos,
    this.canSendVideos,
    this.canSendVideoNotes,
    this.canSendVoiceNotes,
    this.canSendPolls,
    this.canSendOtherMessages,
    this.canAddWebPagePreviews,
    this.canChangeInfo,
    this.canInviteUsers,
    this.canPinMessages,
    this.canManageTopics,
  });

  /// Creates a [ChatPermissions] instance from a JSON map.
  factory ChatPermissions.fromJson(Map<String, dynamic> json) => _$ChatPermissionsFromJson(json);

  /// Converts a [ChatPermissions] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatPermissionsToJson(this);
}
