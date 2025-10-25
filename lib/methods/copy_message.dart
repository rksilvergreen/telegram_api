part of '../telegram_api.dart';

/// Use this method to copy messages of any kind. Service messages, paid media messages, giveaway messages, giveaway winners messages, and invoice messages can't be copied. A quiz poll can be copied only if the value of the field correct_option_id is known to the bot. The method is analogous to the method forwardMessage, but the copied message doesn't have a link to the original message. Returns the MessageId of the sent message on success.
@JsonSerializable()
class CopyMessage {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be sent; required if the message is sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Unique identifier for the chat where the original message was sent (or channel username in the format @channelusername)
  @JsonKey(name: 'from_chat_id')
  final int fromChatId;

  /// Message identifier in the chat specified in from_chat_id
  @JsonKey(name: 'message_id')
  final int messageId;

  /// New start timestamp for the copied video in the message
  @JsonKey(name: 'video_start_timestamp')
  final int? videoStartTimestamp;

  /// New caption for media, 0-1024 characters after entities parsing. If not specified, the original caption is kept
  final String? caption;

  /// Mode for parsing entities in the new caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in the new caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Pass True, if the caption must be shown above the message media. Ignored if a new caption isn't specified.
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// A JSON-serialized object containing the parameters of the suggested post to send; for direct messages chats only. If the message is sent as a reply to another suggested post, then that suggested post is automatically declined.
  @JsonKey(name: 'suggested_post_parameters')
  final SuggestedPostParameters? suggestedPostParameters;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// Additional interface options. A JSON-serialized object for an inline keyboard, custom reply keyboard, instructions to remove a reply keyboard or to force a reply from the user
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [CopyMessage] instance.
  const CopyMessage({
    required this.chatId,
    required this.fromChatId,
    required this.messageId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.videoStartTimestamp,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.suggestedPostParameters,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [CopyMessage] instance from a JSON map.
  factory CopyMessage.fromJson(Map<String, dynamic> json) => _$CopyMessageFromJson(json);

  /// Converts a [CopyMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CopyMessageToJson(this);
}
