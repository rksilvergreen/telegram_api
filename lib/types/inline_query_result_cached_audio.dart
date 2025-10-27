part of '../telegram_api.dart';

/// Represents a link to an MP3 audio file stored on the Telegram servers. By default, this audio file will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the audio.
@JsonSerializable()
class InlineQueryResultCachedAudio extends InlineQueryResult {
  /// Type of the result, must be audio
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid file identifier for the audio file
  @JsonKey(name: 'audio_file_id')
  final String audioFileId;

  /// Optional. Caption, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the audio caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the audio
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultCachedAudio] instance.
  const InlineQueryResultCachedAudio({
    
    required this.id,
    required this.audioFileId,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_audio';

  /// Creates a [InlineQueryResultCachedAudio] instance from a JSON map.
  factory InlineQueryResultCachedAudio.fromJson(Map<String, dynamic> json) =>
      _$InlineQueryResultCachedAudioFromJson(json);

  /// Converts a [InlineQueryResultCachedAudio] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedAudioToJson(this);
}
