part of '../telegram_api.dart';

/// This object contains full information about a chat.
@JsonSerializable()
class ChatFullInfo {
  /// Unique identifier for this chat. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this identifier.
  final int id;

  /// Type of the chat, can be either "private", "group", "supergroup" or "channel"
  final String type;

  /// Optional. Title, for supergroups, channels and group chats
  final String? title;

  /// Optional. Username, for private chats, supergroups and channels if available
  final String? username;

  /// Optional. First name of the other party in a private chat
  @JsonKey(name: 'first_name')
  final String? firstName;

  /// Optional. Last name of the other party in a private chat
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. True, if the supergroup chat is a forum (has topics enabled)
  @JsonKey(name: 'is_forum')
  final bool? isForum;

  /// Optional. True, if the chat is the direct messages chat of a channel
  @JsonKey(name: 'is_direct_messages')
  final bool? isDirectMessages;

  /// Identifier of the accent color for the chat name and backgrounds of the chat photo, reply header, and link preview. See accent colors for more details.
  @JsonKey(name: 'accent_color_id')
  final int accentColorId;

  /// The maximum number of reactions that can be set on a message in the chat
  @JsonKey(name: 'max_reaction_count')
  final int maxReactionCount;

  /// Optional. Chat photo
  final ChatPhoto? photo;

  /// Optional. If non-empty, the list of all active chat usernames; for private chats, supergroups and channels
  @JsonKey(name: 'active_usernames')
  final List<String>? activeUsernames;

  /// Optional. For private chats, the date of birth of the user
  final Birthdate? birthdate;

  /// Optional. For private chats with business accounts, the intro of the business
  @JsonKey(name: 'business_intro')
  final BusinessIntro? businessIntro;

  /// Optional. For private chats with business accounts, the location of the business
  @JsonKey(name: 'business_location')
  final BusinessLocation? businessLocation;

  /// Optional. For private chats with business accounts, the opening hours of the business
  @JsonKey(name: 'business_opening_hours')
  final BusinessOpeningHours? businessOpeningHours;

  /// Optional. For private chats, the personal channel of the user
  @JsonKey(name: 'personal_chat')
  final Chat? personalChat;

  /// Optional. Information about the corresponding channel chat; for direct messages chats only
  @JsonKey(name: 'parent_chat')
  final Chat? parentChat;

  /// Optional. List of available reactions allowed in the chat. If omitted, then all emoji reactions are allowed.
  @JsonKey(name: 'available_reactions')
  final List<Map<String, dynamic>>? availableReactions;

  /// Optional. Custom emoji identifier of the emoji chosen by the chat for the reply header and link preview background
  @JsonKey(name: 'background_custom_emoji_id')
  final String? backgroundCustomEmojiId;

  /// Optional. Identifier of the accent color for the chat's profile background. See profile accent colors for more details.
  @JsonKey(name: 'profile_accent_color_id')
  final int? profileAccentColorId;

  /// Optional. Custom emoji identifier of the emoji chosen by the chat for its profile background
  @JsonKey(name: 'profile_background_custom_emoji_id')
  final String? profileBackgroundCustomEmojiId;

  /// Optional. Custom emoji identifier of the emoji status of the chat or the other party in a private chat
  @JsonKey(name: 'emoji_status_custom_emoji_id')
  final String? emojiStatusCustomEmojiId;

  /// Optional. Expiration date of the emoji status of the chat or the other party in a private chat, in Unix time, if any
  @JsonKey(name: 'emoji_status_expiration_date')
  final int? emojiStatusExpirationDate;

  /// Optional. Bio of the other party in a private chat
  final String? bio;

  /// Optional. True, if privacy settings of the other party in the private chat allows to use tg://user?id=<user_id> links only in chats with the user
  @JsonKey(name: 'has_private_forwards')
  final bool? hasPrivateForwards;

  /// Optional. True, if the privacy settings of the other party restrict sending voice and video note messages in the private chat
  @JsonKey(name: 'has_restricted_voice_and_video_messages')
  final bool? hasRestrictedVoiceAndVideoMessages;

  /// Optional. True, if users need to join the supergroup before they can send messages
  @JsonKey(name: 'join_to_send_messages')
  final bool? joinToSendMessages;

  /// Optional. True, if all users directly joining the supergroup without using an invite link need to be approved by supergroup administrators
  @JsonKey(name: 'join_by_request')
  final bool? joinByRequest;

  /// Optional. Description, for groups, supergroups and channel chats
  final String? description;

  /// Optional. Primary invite link, for groups, supergroups and channel chats
  @JsonKey(name: 'invite_link')
  final String? inviteLink;

  /// Optional. The most recent pinned message (by sending date)
  @JsonKey(name: 'pinned_message')
  final Message? pinnedMessage;

  /// Optional. Default chat member permissions, for groups and supergroups
  final ChatPermissions? permissions;

  /// Information about types of gifts that are accepted by the chat or by the corresponding user for private chats
  @JsonKey(name: 'accepted_gift_types')
  final AcceptedGiftTypes acceptedGiftTypes;

  /// Optional. True, if paid media messages can be sent or forwarded to the channel chat. The field is available only for channel chats.
  @JsonKey(name: 'can_send_paid_media')
  final bool? canSendPaidMedia;

  /// Optional. For supergroups, the minimum allowed delay between consecutive messages sent by each unprivileged user; in seconds
  @JsonKey(name: 'slow_mode_delay')
  final int? slowModeDelay;

  /// Optional. For supergroups, the minimum number of boosts that a non-administrator user needs to add in order to ignore slow mode and chat permissions
  @JsonKey(name: 'unrestrict_boost_count')
  final int? unrestrictBoostCount;

  /// Optional. The time after which all messages sent to the chat will be automatically deleted; in seconds
  @JsonKey(name: 'message_auto_delete_time')
  final int? messageAutoDeleteTime;

  /// Optional. True, if aggressive anti-spam checks are enabled in the supergroup. The field is only available to chat administrators.
  @JsonKey(name: 'has_aggressive_anti_spam_enabled')
  final bool? hasAggressiveAntiSpamEnabled;

  /// Optional. True, if non-administrators can only get the list of bots and administrators in the chat
  @JsonKey(name: 'has_hidden_members')
  final bool? hasHiddenMembers;

  /// Optional. True, if messages from the chat can't be forwarded to other chats
  @JsonKey(name: 'has_protected_content')
  final bool? hasProtectedContent;

  /// Optional. True, if new chat members will have access to old messages; available only to chat administrators
  @JsonKey(name: 'has_visible_history')
  final bool? hasVisibleHistory;

  /// Optional. For supergroups, name of the group sticker set
  @JsonKey(name: 'sticker_set_name')
  final String? stickerSetName;

  /// Optional. True, if the bot can change the group sticker set
  @JsonKey(name: 'can_set_sticker_set')
  final bool? canSetStickerSet;

  /// Optional. For supergroups, the name of the group's custom emoji sticker set. Custom emoji from this set can be used by all users and bots in the group.
  @JsonKey(name: 'custom_emoji_sticker_set_name')
  final String? customEmojiStickerSetName;

  /// Optional. Unique identifier for the linked chat, i.e. the discussion group identifier for a channel and vice versa; for supergroups and channel chats. This identifier may be greater than 32 bits and some programming languages may have difficulty/silent defects in interpreting it. But it is smaller than 52 bits, so a signed 64 bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'linked_chat_id')
  final int? linkedChatId;

  /// Optional. For supergroups, the location to which the supergroup is connected
  final ChatLocation? location;

  /// Constructs a [ChatFullInfo] instance.
  const ChatFullInfo({
    required this.id,
    required this.type,
    required this.accentColorId,
    required this.maxReactionCount,
    required this.acceptedGiftTypes,
    this.title,
    this.username,
    this.firstName,
    this.lastName,
    this.isForum,
    this.isDirectMessages,
    this.photo,
    this.activeUsernames,
    this.birthdate,
    this.businessIntro,
    this.businessLocation,
    this.businessOpeningHours,
    this.personalChat,
    this.parentChat,
    this.availableReactions,
    this.backgroundCustomEmojiId,
    this.profileAccentColorId,
    this.profileBackgroundCustomEmojiId,
    this.emojiStatusCustomEmojiId,
    this.emojiStatusExpirationDate,
    this.bio,
    this.hasPrivateForwards,
    this.hasRestrictedVoiceAndVideoMessages,
    this.joinToSendMessages,
    this.joinByRequest,
    this.description,
    this.inviteLink,
    this.pinnedMessage,
    this.permissions,
    this.canSendPaidMedia,
    this.slowModeDelay,
    this.unrestrictBoostCount,
    this.messageAutoDeleteTime,
    this.hasAggressiveAntiSpamEnabled,
    this.hasHiddenMembers,
    this.hasProtectedContent,
    this.hasVisibleHistory,
    this.stickerSetName,
    this.canSetStickerSet,
    this.customEmojiStickerSetName,
    this.linkedChatId,
    this.location,
  });

  /// Creates a [ChatFullInfo] instance from a JSON map.
  factory ChatFullInfo.fromJson(Map<String, dynamic> json) => _$ChatFullInfoFromJson(json);

  /// Converts a [ChatFullInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatFullInfoToJson(this);
}
