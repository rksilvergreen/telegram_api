part of '../telegram_api.dart';

/// Represents a chat member that is under certain restrictions in the chat. Supergroups only.
@JsonSerializable()
class ChatMemberRestricted extends ChatMember {
  /// The member's status in the chat, always "restricted"
  final String status;

  /// Information about the user
  final User user;

  /// True, if the user is a member of the chat at the moment of the request
  @JsonKey(name: 'is_member')
  final bool isMember;

  /// True, if the user is allowed to send text messages, contacts, giveaways, giveaway winners, invoices, locations and venues
  @JsonKey(name: 'can_send_messages')
  final bool canSendMessages;

  /// True, if the user is allowed to send audios
  @JsonKey(name: 'can_send_audios')
  final bool canSendAudios;

  /// True, if the user is allowed to send documents
  @JsonKey(name: 'can_send_documents')
  final bool canSendDocuments;

  /// True, if the user is allowed to send photos
  @JsonKey(name: 'can_send_photos')
  final bool canSendPhotos;

  /// True, if the user is allowed to send videos
  @JsonKey(name: 'can_send_videos')
  final bool canSendVideos;

  /// True, if the user is allowed to send video notes
  @JsonKey(name: 'can_send_video_notes')
  final bool canSendVideoNotes;

  /// True, if the user is allowed to send voice notes
  @JsonKey(name: 'can_send_voice_notes')
  final bool canSendVoiceNotes;

  /// True, if the user is allowed to send polls and checklists
  @JsonKey(name: 'can_send_polls')
  final bool canSendPolls;

  /// True, if the user is allowed to send animations, games, stickers and use inline bots
  @JsonKey(name: 'can_send_other_messages')
  final bool canSendOtherMessages;

  /// True, if the user is allowed to add web page previews to their messages
  @JsonKey(name: 'can_add_web_page_previews')
  final bool canAddWebPagePreviews;

  /// True, if the user is allowed to change the chat title, photo and other settings
  @JsonKey(name: 'can_change_info')
  final bool canChangeInfo;

  /// True, if the user is allowed to invite new users to the chat
  @JsonKey(name: 'can_invite_users')
  final bool canInviteUsers;

  /// True, if the user is allowed to pin messages
  @JsonKey(name: 'can_pin_messages')
  final bool canPinMessages;

  /// True, if the user is allowed to create forum topics
  @JsonKey(name: 'can_manage_topics')
  final bool canManageTopics;

  /// Date when restrictions will be lifted for this user; Unix time. If 0, then the user is restricted forever
  @JsonKey(name: 'until_date')
  final int untilDate;

  /// Constructs a [ChatMemberRestricted] instance.
  const ChatMemberRestricted({
    
    required this.user,
    required this.isMember,
    required this.canSendMessages,
    required this.canSendAudios,
    required this.canSendDocuments,
    required this.canSendPhotos,
    required this.canSendVideos,
    required this.canSendVideoNotes,
    required this.canSendVoiceNotes,
    required this.canSendPolls,
    required this.canSendOtherMessages,
    required this.canAddWebPagePreviews,
    required this.canChangeInfo,
    required this.canInviteUsers,
    required this.canPinMessages,
    required this.canManageTopics,
    required this.untilDate,
  }) : status = 'restricted';

  /// Creates a [ChatMemberRestricted] instance from a JSON map.
  factory ChatMemberRestricted.fromJson(Map<String, dynamic> json) => _$ChatMemberRestrictedFromJson(json);

  /// Converts a [ChatMemberRestricted] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberRestrictedToJson(this);
}
