part of '../telegram_api.dart';

/// Sends a gift to the given user or channel chat. The gift can't be converted to Telegram Stars by the receiver. Returns True on success.
@JsonSerializable()
class SendGift {
  /// Required if chat_id is not specified. Unique identifier of the target user who will receive the gift.
  @JsonKey(name: 'user_id')
  final int? userId;

  /// Required if user_id is not specified. Unique identifier for the chat or username of the channel (in the format @channelusername) that will receive the gift.
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Identifier of the gift
  @JsonKey(name: 'gift_id')
  final String giftId;

  /// Pass True to pay for the gift upgrade from the bot's balance, thereby making the upgrade free for the receiver
  @JsonKey(name: 'pay_for_upgrade')
  final bool? payForUpgrade;

  /// Text that will be shown along with the gift; 0-128 characters
  final String? text;

  /// Mode for parsing entities in the text. See formatting options for more details. Entities other than "bold", "italic", "underline", "strikethrough", "spoiler", and "custom_emoji" are ignored.
  @JsonKey(name: 'text_parse_mode')
  final String? textParseMode;

  /// A JSON-serialized list of special entities that appear in the gift text. It can be specified instead of text_parse_mode. Entities other than "bold", "italic", "underline", "strikethrough", "spoiler", and "custom_emoji" are ignored.
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Constructs a [SendGift] instance.
  const SendGift({
    required this.giftId,
    this.userId,
    this.chatId,
    this.payForUpgrade,
    this.text,
    this.textParseMode,
    this.textEntities,
  });

  /// Creates a [SendGift] instance from a JSON map.
  factory SendGift.fromJson(Map<String, dynamic> json) => _$SendGiftFromJson(json);

  /// Converts a [SendGift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendGiftToJson(this);
}
