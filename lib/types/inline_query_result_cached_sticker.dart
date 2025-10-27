part of '../telegram_api.dart';

/// Represents a link to a sticker stored on the Telegram servers. By default, this sticker will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the sticker.
@JsonSerializable()
class InlineQueryResultCachedSticker extends InlineQueryResult {
  /// Type of the result, must be sticker
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// A valid file identifier of the sticker
  @JsonKey(name: 'sticker_file_id')
  final String stickerFileId;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the sticker
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Constructs a [InlineQueryResultCachedSticker] instance.
  const InlineQueryResultCachedSticker({
    
    required this.id,
    required this.stickerFileId,
    this.replyMarkup,
    this.inputMessageContent,
  }) : type = 'cached_sticker';

  /// Creates a [InlineQueryResultCachedSticker] instance from a JSON map.
  factory InlineQueryResultCachedSticker.fromJson(Map<String, dynamic> json) =>
      _$InlineQueryResultCachedStickerFromJson(json);

  /// Converts a [InlineQueryResultCachedSticker] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultCachedStickerToJson(this);
}
