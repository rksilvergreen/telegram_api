part of '../telegram_api.dart';

/// Represents a link to a voice recording in an .OGG container encoded with OPUS. By default, this voice recording will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the the voice message.
@JsonSerializable()
class InlineQueryResultVoice extends InlineQueryResult {
  /// Type of the result, must be voice
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL for the voice recording
  @JsonKey(name: 'voice_url')
  final String voiceUrl;

  /// Recording title
  final String title;

  /// Optional. Caption, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the voice message caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Recording duration in seconds
  @JsonKey(name: 'voice_duration')
  final int? voiceDuration;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the voice recording
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultVoice] instance.
  const InlineQueryResultVoice({
    
    required this.id,
    required this.voiceUrl,
    required this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.voiceDuration,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'voice';

  /// Creates a [InlineQueryResultVoice] instance from a JSON map.
  factory InlineQueryResultVoice.fromJson(Map<String, dynamic> json) => _$InlineQueryResultVoiceFromJson(json);

  /// Converts a [InlineQueryResultVoice] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultVoiceToJson(this);
}
