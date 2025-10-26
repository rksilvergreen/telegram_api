part of '../telegram_api.dart';

/// Represents a chat member that has some additional privileges.
@JsonSerializable()
class ChatMemberAdministrator extends ChatMember {
  /// The member's status in the chat, always "administrator"
  final String status;

  /// Information about the user
  final User user;

  /// True, if the bot is allowed to edit administrator privileges of that user
  @JsonKey(name: 'can_be_edited')
  final bool canBeEdited;

  /// True, if the user's presence in the chat is hidden
  @JsonKey(name: 'is_anonymous')
  final bool isAnonymous;

  /// True, if the administrator can access the chat event log, get boost list, see hidden supergroup and channel members, report spam messages, ignore slow mode, and send messages to the chat without paying Telegram Stars. Implied by any other administrator privilege.
  @JsonKey(name: 'can_manage_chat')
  final bool canManageChat;

  /// True, if the administrator can delete messages of other users
  @JsonKey(name: 'can_delete_messages')
  final bool canDeleteMessages;

  /// True, if the administrator can manage video chats
  @JsonKey(name: 'can_manage_video_chats')
  final bool canManageVideoChats;

  /// True, if the administrator can restrict, ban or unban chat members, or access supergroup statistics
  @JsonKey(name: 'can_restrict_members')
  final bool canRestrictMembers;

  /// True, if the administrator can add new administrators with a subset of their own privileges or demote administrators that they have promoted, directly or indirectly (promoted by administrators that were appointed by the user)
  @JsonKey(name: 'can_promote_members')
  final bool canPromoteMembers;

  /// True, if the user is allowed to change the chat title, photo and other settings
  @JsonKey(name: 'can_change_info')
  final bool canChangeInfo;

  /// True, if the user is allowed to invite new users to the chat
  @JsonKey(name: 'can_invite_users')
  final bool canInviteUsers;

  /// True, if the administrator can post stories to the chat
  @JsonKey(name: 'can_post_stories')
  final bool canPostStories;

  /// True, if the administrator can edit stories posted by other users, post stories to the chat page, pin chat stories, and access the chat's story archive
  @JsonKey(name: 'can_edit_stories')
  final bool canEditStories;

  /// True, if the administrator can delete stories posted by other users
  @JsonKey(name: 'can_delete_stories')
  final bool canDeleteStories;

  /// Optional. True, if the administrator can post messages in the channel, approve suggested posts, or access channel statistics; for channels only
  @JsonKey(name: 'can_post_messages')
  final bool? canPostMessages;

  /// Optional. True, if the administrator can edit messages of other users and can pin messages; for channels only
  @JsonKey(name: 'can_edit_messages')
  final bool? canEditMessages;

  /// Optional. True, if the user is allowed to pin messages; for groups and supergroups only
  @JsonKey(name: 'can_pin_messages')
  final bool? canPinMessages;

  /// Optional. True, if the user is allowed to create, rename, close, and reopen forum topics; for supergroups only
  @JsonKey(name: 'can_manage_topics')
  final bool? canManageTopics;

  /// Optional. True, if the administrator can manage direct messages of the channel and decline suggested posts; for channels only
  @JsonKey(name: 'can_manage_direct_messages')
  final bool? canManageDirectMessages;

  /// Optional. Custom title for this user
  @JsonKey(name: 'custom_title')
  final String? customTitle;

  /// Constructs a [ChatMemberAdministrator] instance.
  const ChatMemberAdministrator({
    
    required this.user,
    required this.canBeEdited,
    required this.isAnonymous,
    required this.canManageChat,
    required this.canDeleteMessages,
    required this.canManageVideoChats,
    required this.canRestrictMembers,
    required this.canPromoteMembers,
    required this.canChangeInfo,
    required this.canInviteUsers,
    required this.canPostStories,
    required this.canEditStories,
    required this.canDeleteStories,
    this.canPostMessages,
    this.canEditMessages,
    this.canPinMessages,
    this.canManageTopics,
    this.canManageDirectMessages,
    this.customTitle,
  }) : status = 'administrator';

  /// Creates a [ChatMemberAdministrator] instance from a JSON map.
  factory ChatMemberAdministrator.fromJson(Map<String, dynamic> json) => _$ChatMemberAdministratorFromJson(json);

  /// Converts a [ChatMemberAdministrator] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatMemberAdministratorToJson(this);
}
