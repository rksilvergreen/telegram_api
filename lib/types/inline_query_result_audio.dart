part of '../telegram_api.dart';

/// Represents a link to an MP3 audio file. By default, this audio file will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the audio.
@JsonSerializable()
class InlineQueryResultAudio extends InlineQueryResult {
  /// Type of the result, must be audio
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid URL for the audio file
  @JsonKey(name: 'audio_url')
  final String audioUrl;

  /// Title
  final String title;

  /// Optional. Caption, 0-1024 characters after entities parsing
  final String? caption;

  /// Optional. Mode for parsing entities in the audio caption. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in the caption, which can be specified instead of parse_mode
  @JsonKey(name: 'caption_entities')
  final List<MessageEntity>? captionEntities;

  /// Optional. Performer
  final String? performer;

  /// Optional. Audio duration in seconds
  @JsonKey(name: 'audio_duration')
  final int? audioDuration;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the audio
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultAudio] instance.
  const InlineQueryResultAudio({
    
    required this.id,
    required this.audioUrl,
    required this.title,
    this.caption,
    this.parseMode,
    this.captionEntities,
    this.performer,
    this.audioDuration,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'audio';

  /// Creates a [InlineQueryResultAudio] instance from a JSON map.
  factory InlineQueryResultAudio.fromJson(Map<String, dynamic> json) => _$InlineQueryResultAudioFromJson(json);

  /// Converts a [InlineQueryResultAudio] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultAudioToJson(this);
}
