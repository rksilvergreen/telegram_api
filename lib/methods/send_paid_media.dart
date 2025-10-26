part of '../telegram_api.dart';

/// Use this method to send paid media. On success, the sent Message is returned.
@JsonSerializable()
class SendPaidMedia {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername). If the chat is a channel, all Telegram Star proceeds from this media will be credited to the chat's balance. Otherwise, they will be credited to the bot's balance.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be sent; required if the message is sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// The number of Telegram Stars that must be paid to buy access to the media; 1-10000
  @JsonKey(name: 'star_count')
  final int starCount;

  /// A JSON-serialized array describing the media to be sent; up to 10 items
  @InputPaidMediaConverter()
  final List<InputPaidMedia>media;

  /// Bot-defined paid media payload, 0-128 bytes. This will not be displayed to the user, use it for your internal processes.
  final String? payload;

  /// Media caption, 0-1024 characters after entities parsing
  final String? caption;

  /// Mode for parsing entities in the media caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Pass True, if the caption must be shown above the message media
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

  /// Constructs a [SendPaidMedia] instance.
  const SendPaidMedia({
    required this.chatId,
    required this.starCount,
    required this.media,
    this.businessConnectionId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.payload,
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

  /// Creates a [SendPaidMedia] instance from a JSON map.
  factory SendPaidMedia.fromJson(Map<String, dynamic> json) => _$SendPaidMediaFromJson(json);

  /// Converts a [SendPaidMedia] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendPaidMediaToJson(this);
}
