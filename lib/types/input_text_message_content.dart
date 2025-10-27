part of '../telegram_api.dart';

/// Represents the content of a text message to be sent as the result of an inline query.
@JsonSerializable()
class InputTextMessageContent extends InputMessageContent {
  /// Text of the message to be sent, 1-4096 characters
  @JsonKey(name: 'message_text')
  final String messageText;

  /// Optional. Mode for parsing entities in the message text. See formatting options for more details.
  @JsonKey(name: 'parse_mode')
  final String? parseMode;

  /// Optional. List of special entities that appear in message text, which can be specified instead of parse_mode
  final List<MessageEntity>? entities;

  /// Optional. Link preview generation options for the message
  @JsonKey(name: 'link_preview_options')
  final LinkPreviewOptions? linkPreviewOptions;

  /// Constructs a [InputTextMessageContent] instance.
  const InputTextMessageContent({required this.messageText, this.parseMode, this.entities, this.linkPreviewOptions});

  /// Creates a [InputTextMessageContent] instance from a JSON map.
  factory InputTextMessageContent.fromJson(Map<String, dynamic> json) => _$InputTextMessageContentFromJson(json);

  /// Converts a [InputTextMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputTextMessageContentToJson(this);
}
