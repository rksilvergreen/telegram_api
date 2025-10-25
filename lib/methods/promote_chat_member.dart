part of '../telegram_api.dart';

/// Use this method to promote or demote a user in a supergroup or a channel. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Pass False for all boolean parameters to demote a user. Returns True on success.
@JsonSerializable()
class PromoteChatMember {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Pass True if the administrator's presence in the chat is hidden
  @JsonKey(name: 'is_anonymous')
  final bool? isAnonymous;

  /// Pass True if the administrator can access the chat event log, get boost list, see hidden supergroup and channel members, report spam messages, ignore slow mode, and send messages to the chat without paying Telegram Stars. Implied by any other administrator privilege.
  @JsonKey(name: 'can_manage_chat')
  final bool? canManageChat;

  /// Pass True if the administrator can delete messages of other users
  @JsonKey(name: 'can_delete_messages')
  final bool? canDeleteMessages;

  /// Pass True if the administrator can manage video chats
  @JsonKey(name: 'can_manage_video_chats')
  final bool? canManageVideoChats;

  /// Pass True if the administrator can restrict, ban or unban chat members, or access supergroup statistics
  @JsonKey(name: 'can_restrict_members')
  final bool? canRestrictMembers;

  /// Pass True if the administrator can add new administrators with a subset of their own privileges or demote administrators that they have promoted, directly or indirectly (promoted by administrators that were appointed by him)
  @JsonKey(name: 'can_promote_members')
  final bool? canPromoteMembers;

  /// Pass True if the administrator can change chat title, photo and other settings
  @JsonKey(name: 'can_change_info')
  final bool? canChangeInfo;

  /// Pass True if the administrator can invite new users to the chat
  @JsonKey(name: 'can_invite_users')
  final bool? canInviteUsers;

  /// Pass True if the administrator can post stories to the chat
  @JsonKey(name: 'can_post_stories')
  final bool? canPostStories;

  /// Pass True if the administrator can edit stories posted by other users, post stories to the chat page, pin chat stories, and access the chat's story archive
  @JsonKey(name: 'can_edit_stories')
  final bool? canEditStories;

  /// Pass True if the administrator can delete stories posted by other users
  @JsonKey(name: 'can_delete_stories')
  final bool? canDeleteStories;

  /// Pass True if the administrator can post messages in the channel, approve suggested posts, or access channel statistics; for channels only
  @JsonKey(name: 'can_post_messages')
  final bool? canPostMessages;

  /// Pass True if the administrator can edit messages of other users and can pin messages; for channels only
  @JsonKey(name: 'can_edit_messages')
  final bool? canEditMessages;

  /// Pass True if the administrator can pin messages; for supergroups only
  @JsonKey(name: 'can_pin_messages')
  final bool? canPinMessages;

  /// Pass True if the user is allowed to create, rename, close, and reopen forum topics; for supergroups only
  @JsonKey(name: 'can_manage_topics')
  final bool? canManageTopics;

  /// Pass True if the administrator can manage direct messages within the channel and decline suggested posts; for channels only
  @JsonKey(name: 'can_manage_direct_messages')
  final bool? canManageDirectMessages;

  /// Constructs a [PromoteChatMember] instance.
  const PromoteChatMember({
    required this.chatId,
    required this.userId,
    this.isAnonymous,
    this.canManageChat,
    this.canDeleteMessages,
    this.canManageVideoChats,
    this.canRestrictMembers,
    this.canPromoteMembers,
    this.canChangeInfo,
    this.canInviteUsers,
    this.canPostStories,
    this.canEditStories,
    this.canDeleteStories,
    this.canPostMessages,
    this.canEditMessages,
    this.canPinMessages,
    this.canManageTopics,
    this.canManageDirectMessages,
  });

  /// Creates a [PromoteChatMember] instance from a JSON map.
  factory PromoteChatMember.fromJson(Map<String, dynamic> json) => _$PromoteChatMemberFromJson(json);

  /// Converts a [PromoteChatMember] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PromoteChatMemberToJson(this);
}
