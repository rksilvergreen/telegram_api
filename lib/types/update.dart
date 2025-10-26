part of '../telegram_api.dart';

/// This object represents an incoming update. At most one of the optional parameters can be present in any given update.
@JsonSerializable()
class Update {
  /// The update's unique identifier. Update identifiers start from a certain positive number and increase sequentially. This identifier becomes especially handy if you're using webhooks, since it allows you to ignore repeated updates or to restore the correct update sequence, should they get out of order. If there are no new updates for at least a week, then identifier of the next update will be chosen randomly instead of sequentially.
  @JsonKey(name: 'update_id')
  final int updateId;

  /// Optional. New incoming message of any kind - text, photo, sticker, etc.
  final Message? message;

  /// Optional. New version of a message that is known to the bot and was edited. This update may at times be triggered by changes to message fields that are either unavailable or not actively used by your bot.
  @JsonKey(name: 'edited_message')
  final Message? editedMessage;

  /// Optional. New incoming channel post of any kind - text, photo, sticker, etc.
  @JsonKey(name: 'channel_post')
  final Message? channelPost;

  /// Optional. New version of a channel post that is known to the bot and was edited. This update may at times be triggered by changes to message fields that are either unavailable or not actively used by your bot.
  @JsonKey(name: 'edited_channel_post')
  final Message? editedChannelPost;

  /// Optional. The bot was connected to or disconnected from a business account, or a user edited an existing connection with the bot
  @JsonKey(name: 'business_connection')
  final Map<String, dynamic>? businessConnection;

  /// Optional. New message from a connected business account
  @JsonKey(name: 'business_message')
  final Message? businessMessage;

  /// Optional. New version of a message from a connected business account
  @JsonKey(name: 'edited_business_message')
  final Message? editedBusinessMessage;

  /// Optional. Messages were deleted from a connected business account
  @JsonKey(name: 'deleted_business_messages')
  final Map<String, dynamic>? deletedBusinessMessages;

  /// Optional. A reaction to a message was changed by a user. The bot must be an administrator in the chat and must explicitly specify "message_reaction" in the list of allowed_updates to receive these updates. The update isn't received for reactions set by bots.
  @JsonKey(name: 'message_reaction')
  final Map<String, dynamic>? messageReaction;

  /// Optional. Reactions to a message with anonymous reactions were changed. The bot must be an administrator in the chat and must explicitly specify "message_reaction_count" in the list of allowed_updates to receive these updates. The updates are grouped and can be sent with delay up to a few minutes.
  @JsonKey(name: 'message_reaction_count')
  final Map<String, dynamic>? messageReactionCount;

  /// Optional. New incoming inline query
  @JsonKey(name: 'inline_query')
  final Map<String, dynamic>? inlineQuery;

  /// Optional. The result of an inline query that was chosen by a user and sent to their chat partner. Please see our documentation on the feedback collecting for details on how to enable these updates for your bot.
  @JsonKey(name: 'chosen_inline_result')
  final Map<String, dynamic>? chosenInlineResult;

  /// Optional. New incoming callback query
  @JsonKey(name: 'callback_query')
  final Map<String, dynamic>? callbackQuery;

  /// Optional. New incoming shipping query. Only for invoices with flexible price
  @JsonKey(name: 'shipping_query')
  final Map<String, dynamic>? shippingQuery;

  /// Optional. New incoming pre-checkout query. Contains full information about checkout
  @JsonKey(name: 'pre_checkout_query')
  final Map<String, dynamic>? preCheckoutQuery;

  /// Optional. A user purchased paid media with a non-empty payload sent by the bot in a non-channel chat
  @JsonKey(name: 'purchased_paid_media')
  final Map<String, dynamic>? purchasedPaidMedia;

  /// Optional. New poll state. Bots receive only updates about manually stopped polls and polls, which are sent by the bot
  final Poll? poll;

  /// Optional. A user changed their answer in a non-anonymous poll. Bots receive new votes only in polls that were sent by the bot itself.
  @JsonKey(name: 'poll_answer')
  final Map<String, dynamic>? pollAnswer;

  /// Optional. The bot's chat member status was updated in a chat. For private chats, this update is received only when the bot is blocked or unblocked by the user.
  @JsonKey(name: 'my_chat_member')
  final Map<String, dynamic>? myChatMember;

  /// Optional. A chat member's status was updated in a chat. The bot must be an administrator in the chat and must explicitly specify "chat_member" in the list of allowed_updates to receive these updates.
  @JsonKey(name: 'chat_member')
  final Map<String, dynamic>? chatMember;

  /// Optional. A request to join the chat has been sent. The bot must have the can_invite_users administrator right in the chat to receive these updates.
  @JsonKey(name: 'chat_join_request')
  final Map<String, dynamic>? chatJoinRequest;

  /// Optional. A chat boost was added or changed. The bot must be an administrator in the chat to receive these updates.
  @JsonKey(name: 'chat_boost')
  final Map<String, dynamic>? chatBoost;

  /// Optional. A boost was removed from a chat. The bot must be an administrator in the chat to receive these updates.
  @JsonKey(name: 'removed_chat_boost')
  final Map<String, dynamic>? removedChatBoost;

  /// Constructs a [Update] instance.
  const Update({
    required this.updateId,
    this.message,
    this.editedMessage,
    this.channelPost,
    this.editedChannelPost,
    this.businessConnection,
    this.businessMessage,
    this.editedBusinessMessage,
    this.deletedBusinessMessages,
    this.messageReaction,
    this.messageReactionCount,
    this.inlineQuery,
    this.chosenInlineResult,
    this.callbackQuery,
    this.shippingQuery,
    this.preCheckoutQuery,
    this.purchasedPaidMedia,
    this.poll,
    this.pollAnswer,
    this.myChatMember,
    this.chatMember,
    this.chatJoinRequest,
    this.chatBoost,
    this.removedChatBoost,
  });

  /// Creates a [Update] instance from a JSON map.
  factory Update.fromJson(Map<String, dynamic> json) => _$UpdateFromJson(json);

  /// Converts a [Update] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UpdateToJson(this);
}
