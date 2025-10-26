part of '../telegram_api.dart';

/// This object represents a message.
@JsonSerializable()
class Message {
  /// Unique message identifier inside this chat. In specific instances (e.g., message containing a video sent to a big chat), the server might automatically schedule a message instead of sending it immediately. In such cases, this field will be 0 and the relevant message will be unusable until it is actually sent
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Optional. Unique identifier of a message thread to which the message belongs; for supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Optional. Information about the direct messages chat topic that contains the message
  @JsonKey(name: 'direct_messages_topic')
  final Map<String, dynamic>? directMessagesTopic;

  /// Optional. Sender of the message; may be empty for messages sent to channels. For backward compatibility, if the message was sent on behalf of a chat, the field contains a fake sender user in non-channel chats
  final User? from;

  /// Optional. Sender of the message when sent on behalf of a chat. For example, the supergroup itself for messages sent by its anonymous administrators or a linked channel for messages automatically forwarded to the channel's discussion group. For backward compatibility, if the message was sent on behalf of a chat, the field from contains a fake sender user in non-channel chats.
  @JsonKey(name: 'sender_chat')
  final Chat? senderChat;

  /// Optional. If the sender of the message boosted the chat, the number of boosts added by the user
  @JsonKey(name: 'sender_boost_count')
  final int? senderBoostCount;

  /// Optional. The bot that actually sent the message on behalf of the business account. Available only for outgoing messages sent on behalf of the connected business account.
  @JsonKey(name: 'sender_business_bot')
  final User? senderBusinessBot;

  /// Date the message was sent in Unix time. It is always a positive number, representing a valid date.
  final int date;

  /// Optional. Unique identifier of the business connection from which the message was received. If non-empty, the message belongs to a chat of the corresponding business account that is independent from any potential bot chat which might share the same identifier.
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Chat the message belongs to
  final Chat chat;

  /// Optional. Information about the original message for forwarded messages
  @JsonKey(name: 'forward_origin')
  final Map<String, dynamic>? forwardOrigin;

  /// Optional. True, if the message is sent to a forum topic
  @JsonKey(name: 'is_topic_message')
  final bool? isTopicMessage;

  /// Optional. True, if the message is a channel post that was automatically forwarded to the connected discussion group
  @JsonKey(name: 'is_automatic_forward')
  final bool? isAutomaticForward;

  /// Optional. For replies in the same chat and message thread, the original message. Note that the Message object in this field will not contain further reply_to_message fields even if it itself is a reply.
  @JsonKey(name: 'reply_to_message')
  final Message? replyToMessage;

  /// Optional. Information about the message that is being replied to, which may come from another chat or forum topic
  @JsonKey(name: 'external_reply')
  final Map<String, dynamic>? externalReply;

  /// Optional. For replies that quote part of the original message, the quoted part of the message
  final TextQuote? quote;

  /// Optional. For replies to a story, the original story
  @JsonKey(name: 'reply_to_story')
  final Map<String, dynamic>? replyToStory;

  /// Optional. Identifier of the specific checklist task that is being replied to
  @JsonKey(name: 'reply_to_checklist_task_id')
  final int? replyToChecklistTaskId;

  /// Optional. Bot through which the message was sent
  @JsonKey(name: 'via_bot')
  final User? viaBot;

  /// Optional. Date the message was last edited in Unix time
  @JsonKey(name: 'edit_date')
  final int? editDate;

  /// Optional. True, if the message can't be forwarded
  @JsonKey(name: 'has_protected_content')
  final bool? hasProtectedContent;

  /// Optional. True, if the message was sent by an implicit action, for example, as an away or a greeting business message, or as a scheduled message
  @JsonKey(name: 'is_from_offline')
  final bool? isFromOffline;

  /// Optional. True, if the message is a paid post. Note that such posts must not be deleted for 24 hours to receive the payment and can't be edited.
  @JsonKey(name: 'is_paid_post')
  final bool? isPaidPost;

  /// Optional. The unique identifier of a media message group this message belongs to
  @JsonKey(name: 'media_group_id')
  final String? mediaGroupId;

  /// Optional. Signature of the post author for messages in channels, or the custom title of an anonymous group administrator
  @JsonKey(name: 'author_signature')
  final String? authorSignature;

  /// Optional. The number of Telegram Stars that were paid by the sender of the message to send it
  @JsonKey(name: 'paid_star_count')
  final int? paidStarCount;

  /// Optional. For text messages, the actual UTF-8 text of the message
  final String? text;

  /// Optional. For text messages, special entities like usernames, URLs, bot commands, etc. that appear in the text
  final List<MessageEntity>? entities;

  /// Optional. Options used for link preview generation for the message, if it is a text message and link preview options were changed
  @JsonKey(name: 'link_preview_options')
  final Map<String, dynamic>? linkPreviewOptions;

  /// Optional. Information about suggested post parameters if the message is a suggested post in a channel direct messages chat. If the message is an approved or declined suggested post, then it can't be edited.
  @JsonKey(name: 'suggested_post_info')
  final Map<String, dynamic>? suggestedPostInfo;

  /// Optional. Unique identifier of the message effect added to the message
  @JsonKey(name: 'effect_id')
  final String? effectId;

  /// Optional. Message is an animation, information about the animation. For backward compatibility, when this field is set, the document field will also be set
  final Animation? animation;

  /// Optional. Message is an audio file, information about the file
  final Audio? audio;

  /// Optional. Message is a general file, information about the file
  final Document? document;

  /// Optional. Message contains paid media; information about the paid media
  @JsonKey(name: 'paid_media')
  final Map<String, dynamic>? paidMedia;

  /// Optional. Message is a photo, available sizes of the photo
  final List<Map<String, dynamic>>? photo;

  /// Optional. Message is a sticker, information about the sticker
  final Sticker? sticker;

  /// Optional. Message is a forwarded story
  final Story? story;

  /// Optional. Message is a video, information about the video
  final Video? video;

  /// Optional. Message is a video note, information about the video message
  @JsonKey(name: 'video_note')
  final Map<String, dynamic>? videoNote;

  /// Optional. Message is a voice message, information about the file
  final Voice? voice;

  /// Optional. Caption for the animation, audio, document, paid media, photo, video or voice
  final String? caption;

  /// Optional. For messages with a caption, special entities like usernames, URLs, bot commands, etc. that appear in the caption
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. True, if the caption must be shown above the message media
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Optional. True, if the message media is covered by a spoiler animation
  @JsonKey(name: 'has_media_spoiler')
  final bool? hasMediaSpoiler;

  /// Optional. Message is a checklist
  final Checklist? checklist;

  /// Optional. Message is a shared contact, information about the contact
  final Contact? contact;

  /// Optional. Message is a dice with random value
  final Dice? dice;

  /// Optional. Message is a game, information about the game. More about games: https://core.telegram.org/bots/api#games
  final Game? game;

  /// Optional. Message is a native poll, information about the poll
  final Poll? poll;

  /// Optional. Message is a venue, information about the venue. For backward compatibility, when this field is set, the location field will also be set
  final Venue? venue;

  /// Optional. Message is a shared location, information about the location
  final Location? location;

  /// Optional. New members that were added to the group or supergroup and information about them (the bot itself may be one of these members)
  @JsonKey(name: 'new_chat_members')
  final List<User>? newChatMembers;

  /// Optional. A member was removed from the group, information about them (this member may be the bot itself)
  @JsonKey(name: 'left_chat_member')
  final User? leftChatMember;

  /// Optional. A chat title was changed to this value
  @JsonKey(name: 'new_chat_title')
  final String? newChatTitle;

  /// Optional. A chat photo was change to this value
  @JsonKey(name: 'new_chat_photo')
  final List<Map<String, dynamic>>? newChatPhoto;

  /// Optional. Service message: the chat photo was deleted
  @JsonKey(name: 'delete_chat_photo')
  final bool? deleteChatPhoto;

  /// Optional. Service message: the group has been created
  @JsonKey(name: 'group_chat_created')
  final bool? groupChatCreated;

  /// Optional. Service message: the supergroup has been created. This field can't be received in a message coming through updates, because bot can't be a member of a supergroup when it is created. It can only be found in reply_to_message if someone replies to a very first message in a directly created supergroup.
  @JsonKey(name: 'supergroup_chat_created')
  final bool? supergroupChatCreated;

  /// Optional. Service message: the channel has been created. This field can't be received in a message coming through updates, because bot can't be a member of a channel when it is created. It can only be found in reply_to_message if someone replies to a very first message in a channel.
  @JsonKey(name: 'channel_chat_created')
  final bool? channelChatCreated;

  /// Optional. Service message: auto-delete timer settings changed in the chat
  @JsonKey(name: 'message_auto_delete_timer_changed')
  final Map<String, dynamic>? messageAutoDeleteTimerChanged;

  /// Optional. The group has been migrated to a supergroup with the specified identifier. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'migrate_to_chat_id')
  final int? migrateToChatId;

  /// Optional. The supergroup has been migrated from a group with the specified identifier. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'migrate_from_chat_id')
  final int? migrateFromChatId;

  /// Optional. Specified message was pinned. Note that the Message object in this field will not contain further reply_to_message fields even if it itself is a reply.
  @JsonKey(name: 'pinned_message')
  final Map<String, dynamic>? pinnedMessage;

  /// Optional. Message is an invoice for a payment, information about the invoice. More about payments: https://core.telegram.org/bots/api#payments
  final Invoice? invoice;

  /// Optional. Message is a service message about a successful payment, information about the payment. More about payments: https://core.telegram.org/bots/api#payments
  @JsonKey(name: 'successful_payment')
  final Map<String, dynamic>? successfulPayment;

  /// Optional. Message is a service message about a refunded payment, information about the payment. More about payments: https://core.telegram.org/bots/api#payments
  @JsonKey(name: 'refunded_payment')
  final Map<String, dynamic>? refundedPayment;

  /// Optional. Service message: users were shared with the bot
  @JsonKey(name: 'users_shared')
  final Map<String, dynamic>? usersShared;

  /// Optional. Service message: a chat was shared with the bot
  @JsonKey(name: 'chat_shared')
  final Map<String, dynamic>? chatShared;

  /// Optional. Service message: a regular gift was sent or received
  final GiftInfo? gift;

  /// Optional. Service message: a unique gift was sent or received
  @JsonKey(name: 'unique_gift')
  final Map<String, dynamic>? uniqueGift;

  /// Optional. The domain name of the website on which the user has logged in. More about Telegram Login: https://core.telegram.org/widgets/login
  @JsonKey(name: 'connected_website')
  final String? connectedWebsite;

  /// Optional. Service message: the user allowed the bot to write messages after adding it to the attachment or side menu, launching a Web App from a link, or accepting an explicit request from a Web App sent by the method requestWriteAccess
  @JsonKey(name: 'write_access_allowed')
  final Map<String, dynamic>? writeAccessAllowed;

  /// Optional. Telegram Passport data
  @JsonKey(name: 'passport_data')
  final Map<String, dynamic>? passportData;

  /// Optional. Service message. A user in the chat triggered another user's proximity alert while sharing Live Location.
  @JsonKey(name: 'proximity_alert_triggered')
  final Map<String, dynamic>? proximityAlertTriggered;

  /// Optional. Service message: user boosted the chat
  @JsonKey(name: 'boost_added')
  final Map<String, dynamic>? boostAdded;

  /// Optional. Service message: chat background set
  @JsonKey(name: 'chat_background_set')
  final Map<String, dynamic>? chatBackgroundSet;

  /// Optional. Service message: some tasks in a checklist were marked as done or not done
  @JsonKey(name: 'checklist_tasks_done')
  final Map<String, dynamic>? checklistTasksDone;

  /// Optional. Service message: tasks were added to a checklist
  @JsonKey(name: 'checklist_tasks_added')
  final Map<String, dynamic>? checklistTasksAdded;

  /// Optional. Service message: the price for paid messages in the corresponding direct messages chat of a channel has changed
  @JsonKey(name: 'direct_message_price_changed')
  final Map<String, dynamic>? directMessagePriceChanged;

  /// Optional. Service message: forum topic created
  @JsonKey(name: 'forum_topic_created')
  final Map<String, dynamic>? forumTopicCreated;

  /// Optional. Service message: forum topic edited
  @JsonKey(name: 'forum_topic_edited')
  final Map<String, dynamic>? forumTopicEdited;

  /// Optional. Service message: forum topic closed
  @JsonKey(name: 'forum_topic_closed')
  final Map<String, dynamic>? forumTopicClosed;

  /// Optional. Service message: forum topic reopened
  @JsonKey(name: 'forum_topic_reopened')
  final Map<String, dynamic>? forumTopicReopened;

  /// Optional. Service message: the 'General' forum topic hidden
  @JsonKey(name: 'general_forum_topic_hidden')
  final Map<String, dynamic>? generalForumTopicHidden;

  /// Optional. Service message: the 'General' forum topic unhidden
  @JsonKey(name: 'general_forum_topic_unhidden')
  final Map<String, dynamic>? generalForumTopicUnhidden;

  /// Optional. Service message: a scheduled giveaway was created
  @JsonKey(name: 'giveaway_created')
  final Map<String, dynamic>? giveawayCreated;

  /// Optional. The message is a scheduled giveaway message
  final Giveaway? giveaway;

  /// Optional. A giveaway with public winners was completed
  @JsonKey(name: 'giveaway_winners')
  final Map<String, dynamic>? giveawayWinners;

  /// Optional. Service message: a giveaway without public winners was completed
  @JsonKey(name: 'giveaway_completed')
  final Map<String, dynamic>? giveawayCompleted;

  /// Optional. Service message: the price for paid messages has changed in the chat
  @JsonKey(name: 'paid_message_price_changed')
  final Map<String, dynamic>? paidMessagePriceChanged;

  /// Optional. Service message: a suggested post was approved
  @JsonKey(name: 'suggested_post_approved')
  final Map<String, dynamic>? suggestedPostApproved;

  /// Optional. Service message: approval of a suggested post has failed
  @JsonKey(name: 'suggested_post_approval_failed')
  final Map<String, dynamic>? suggestedPostApprovalFailed;

  /// Optional. Service message: a suggested post was declined
  @JsonKey(name: 'suggested_post_declined')
  final Map<String, dynamic>? suggestedPostDeclined;

  /// Optional. Service message: payment for a suggested post was received
  @JsonKey(name: 'suggested_post_paid')
  final Map<String, dynamic>? suggestedPostPaid;

  /// Optional. Service message: payment for a suggested post was refunded
  @JsonKey(name: 'suggested_post_refunded')
  final Map<String, dynamic>? suggestedPostRefunded;

  /// Optional. Service message: video chat scheduled
  @JsonKey(name: 'video_chat_scheduled')
  final Map<String, dynamic>? videoChatScheduled;

  /// Optional. Service message: video chat started
  @JsonKey(name: 'video_chat_started')
  final Map<String, dynamic>? videoChatStarted;

  /// Optional. Service message: video chat ended
  @JsonKey(name: 'video_chat_ended')
  final Map<String, dynamic>? videoChatEnded;

  /// Optional. Service message: new participants invited to a video chat
  @JsonKey(name: 'video_chat_participants_invited')
  final Map<String, dynamic>? videoChatParticipantsInvited;

  /// Optional. Service message: data sent by a Web App
  @JsonKey(name: 'web_app_data')
  final Map<String, dynamic>? webAppData;

  /// Optional. Inline keyboard attached to the message. login_url buttons are represented as ordinary url buttons.
  @JsonKey(name: 'reply_markup')
  final Map<String, dynamic>? replyMarkup;

  /// Constructs a [Message] instance.
  const Message({
    required this.messageId,
    required this.date,
    required this.chat,
    this.messageThreadId,
    this.directMessagesTopic,
    this.from,
    this.senderChat,
    this.senderBoostCount,
    this.senderBusinessBot,
    this.businessConnectionId,
    this.forwardOrigin,
    this.isTopicMessage,
    this.isAutomaticForward,
    this.replyToMessage,
    this.externalReply,
    this.quote,
    this.replyToStory,
    this.replyToChecklistTaskId,
    this.viaBot,
    this.editDate,
    this.hasProtectedContent,
    this.isFromOffline,
    this.isPaidPost,
    this.mediaGroupId,
    this.authorSignature,
    this.paidStarCount,
    this.text,
    this.entities,
    this.linkPreviewOptions,
    this.suggestedPostInfo,
    this.effectId,
    this.animation,
    this.audio,
    this.document,
    this.paidMedia,
    this.photo,
    this.sticker,
    this.story,
    this.video,
    this.videoNote,
    this.voice,
    this.caption,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.hasMediaSpoiler,
    this.checklist,
    this.contact,
    this.dice,
    this.game,
    this.poll,
    this.venue,
    this.location,
    this.newChatMembers,
    this.leftChatMember,
    this.newChatTitle,
    this.newChatPhoto,
    this.deleteChatPhoto,
    this.groupChatCreated,
    this.supergroupChatCreated,
    this.channelChatCreated,
    this.messageAutoDeleteTimerChanged,
    this.migrateToChatId,
    this.migrateFromChatId,
    this.pinnedMessage,
    this.invoice,
    this.successfulPayment,
    this.refundedPayment,
    this.usersShared,
    this.chatShared,
    this.gift,
    this.uniqueGift,
    this.connectedWebsite,
    this.writeAccessAllowed,
    this.passportData,
    this.proximityAlertTriggered,
    this.boostAdded,
    this.chatBackgroundSet,
    this.checklistTasksDone,
    this.checklistTasksAdded,
    this.directMessagePriceChanged,
    this.forumTopicCreated,
    this.forumTopicEdited,
    this.forumTopicClosed,
    this.forumTopicReopened,
    this.generalForumTopicHidden,
    this.generalForumTopicUnhidden,
    this.giveawayCreated,
    this.giveaway,
    this.giveawayWinners,
    this.giveawayCompleted,
    this.paidMessagePriceChanged,
    this.suggestedPostApproved,
    this.suggestedPostApprovalFailed,
    this.suggestedPostDeclined,
    this.suggestedPostPaid,
    this.suggestedPostRefunded,
    this.videoChatScheduled,
    this.videoChatStarted,
    this.videoChatEnded,
    this.videoChatParticipantsInvited,
    this.webAppData,
    this.replyMarkup,
  });

  /// Creates a [Message] instance from a JSON map.
  factory Message.fromJson(Map<String, dynamic> json) => _$MessageFromJson(json);

  /// Converts a [Message] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageToJson(this);
}
