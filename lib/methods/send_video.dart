part of '../telegram_api.dart';

/// Use this method to send video files, Telegram clients support MPEG4 videos (other formats may be sent as Document). On success, the sent Message is returned. Bots can currently send video files of up to 50 MB in size, this limit may be changed in the future.
@JsonSerializable()
class SendVideo {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be sent; required if the message is sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Video to send. Pass a file_id as String to send a video that exists on the Telegram servers (recommended), pass an HTTP URL as a String for Telegram to get a video from the Internet, or upload a new video using multipart/form-data. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final InputFile video;

  /// Duration of sent video in seconds
  final int? duration;

  /// Video width
  final int? width;

  /// Video height
  final int? height;

  /// Thumbnail of the file sent; can be ignored if thumbnail generation for the file is supported server-side. The thumbnail should be in JPEG format and less than 200 kB in size. A thumbnail's width and height should not exceed 320. Ignored if the file is not uploaded using multipart/form-data. Thumbnails can't be reused and can be only uploaded as a new file, so you can pass "attach://<file_attach_name>" if the thumbnail was uploaded using multipart/form-data under <file_attach_name>. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final InputFile? thumbnail;

  /// Cover for the video in the message. Pass a file_id to send a file that exists on the Telegram servers (recommended), pass an HTTP URL for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new one using multipart/form-data under <file_attach_name> name. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final InputFile? cover;

  /// Start timestamp for the video in the message
  @JsonKey(name: 'start_timestamp')
  final int? startTimestamp;

  /// Video caption (may also be used when resending videos by file_id), 0-1024 characters after entities parsing
  final String? caption;

  /// Mode for parsing entities in the video caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// A JSON-serialized list of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Pass True, if the caption must be shown above the message media
  @JsonKey(name: 'show_caption_above_media')
  final bool? showCaptionAboveMedia;

  /// Pass True if the video needs to be covered with a spoiler animation
  @JsonKey(name: 'has_spoiler')
  final bool? hasSpoiler;

  /// Pass True if the uploaded video is suitable for streaming
  @JsonKey(name: 'supports_streaming')
  final bool? supportsStreaming;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// A JSON-serialized object containing the parameters of the suggested post to send; for direct messages chats only. If the message is sent as a reply to another suggested post, then that suggested post is automatically declined.
  @JsonKey(name: 'suggested_post_parameters')
  final SuggestedPostParameters? suggestedPostParameters;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// Additional interface options. A JSON-serialized object for an inline keyboard, custom reply keyboard, instructions to remove a reply keyboard or to force a reply from the user
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendVideo] instance.
  const SendVideo({
    required this.chatId,
    required this.video,
    this.businessConnectionId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.duration,
    this.width,
    this.height,
    this.thumbnail,
    this.cover,
    this.startTimestamp,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.showCaptionAboveMedia,
    this.hasSpoiler,
    this.supportsStreaming,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.suggestedPostParameters,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendVideo] instance from a JSON map.
  factory SendVideo.fromJson(Map<String, dynamic> json) => _$SendVideoFromJson(json);

  /// Converts a [SendVideo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendVideoToJson(this);
}
