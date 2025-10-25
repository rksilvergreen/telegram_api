part of '../telegram_api.dart';

/// This object contains information about the quoted part of a message that is replied to by the given message.
@JsonSerializable()
class TextQuote {
  /// Text of the quoted part of a message that is replied to by the given message
  final String text;

  /// Optional. Special entities that appear in the quote. Currently, only bold, italic, underline, strikethrough, spoiler, and custom_emoji entities are kept in quotes.
  final List<MessageEntity>? entities;

  /// Approximate quote position in the original message in UTF-16 code units as specified by the sender
  final int position;

  /// Optional. True, if the quote was chosen manually by the message sender. Otherwise, the quote was added automatically by the server.
  @JsonKey(name: 'is_manual')
  final bool? isManual;

  /// Constructs a [TextQuote] instance.
  const TextQuote({required this.text, required this.position, this.entities, this.isManual});

  /// Creates a [TextQuote] instance from a JSON map.
  factory TextQuote.fromJson(Map<String, dynamic> json) => _$TextQuoteFromJson(json);

  /// Converts a [TextQuote] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TextQuoteToJson(this);
}
