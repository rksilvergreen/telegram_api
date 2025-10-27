part of '../telegram_api.dart';

/// Represents a link to a voice message stored on the Telegram servers. By default, this voice message will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the voice message.
@JsonSerializable()
class InlineQueryResultCachedVoice extends InlineQueryResult {
  /// Type of the result, must be voice
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid file identifier for the voice message
  @JsonKey(name: 'voice_file_id')
  final String voiceFileId;

  /// Voice message title
  final String title;

  /// Optional. Caption, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the voice message caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the voice message
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultCachedVoice] instance.
  const InlineQueryResultCachedVoice({
    
    required this.id,
    required this.voiceFileId,
    required this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_voice';

  /// Creates a [InlineQueryResultCachedVoice] instance from a JSON map.
  factory InlineQueryResultCachedVoice.fromJson(Map<String, dynamic> json) =>
      _$InlineQueryResultCachedVoiceFromJson(json);

  /// Converts a [InlineQueryResultCachedVoice] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedVoiceToJson(this);
}
