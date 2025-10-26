part of '../telegram_api.dart';

/// This object represents one special entity in a text message. For example, hashtags, usernames, URLs, etc.
@JsonSerializable()
class MessageEntity {
  /// Type of the entity. Currently, can be "mention" (@username), "hashtag" (#hashtag or #hashtag@chatusername), "cashtag" ($USD or $USD@chatusername), "bot_command" (/start@jobs_bot), "url" (https://telegram.org), "email" (do-not-reply@telegram.org), "phone_number" (+1-212-555-0123), "bold" (bold text), "italic" (italic text), "underline" (underlined text), "strikethrough" (strikethrough text), "spoiler" (spoiler message), "blockquote" (block quotation), "expandable_blockquote" (collapsed-by-default block quotation), "code" (monowidth string), "pre" (monowidth block), "text_link" (for clickable text URLs), "text_mention" (for users without usernames), "custom_emoji" (for inline custom emoji stickers)
  final String type;

  /// Offset in UTF-16 code units to the start of the entity
  final int offset;

  /// Length of the entity in UTF-16 code units
  final int length;

  /// Optional. For "text_link" only, URL that will be opened after user taps on the text
  final String? url;

  /// Optional. For "text_mention" only, the mentioned user
  final User? user;

  /// Optional. For "pre" only, the programming language of the entity text
  final String? language;

  /// Optional. For "custom_emoji" only, unique identifier of the custom emoji. Use getCustomEmojiStickers to get full information about the sticker
  @JsonKey(name: 'custom_emoji_id')
  final String? customEmojiId;

  /// Constructs a [MessageEntity] instance.
  const MessageEntity({
    required this.type,
    required this.offset,
    required this.length,
    this.url,
    this.user,
    this.language,
    this.customEmojiId,
  });

  /// Creates a [MessageEntity] instance from a JSON map.
  factory MessageEntity.fromJson(Map<String, dynamic> json) => _$MessageEntityFromJson(json);

  /// Converts a [MessageEntity] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageEntityToJson(this);
}
