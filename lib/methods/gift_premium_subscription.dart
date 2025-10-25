part of '../telegram_api.dart';

/// Gifts a Telegram Premium subscription to the given user. Returns True on success.
@JsonSerializable()
class GiftPremiumSubscription {
  /// Unique identifier of the target user who will receive a Telegram Premium subscription
  @JsonKey(name: 'user_id')
  final int userId;

  /// Number of months the Telegram Premium subscription will be active for the user; must be one of 3, 6, or 12
  @JsonKey(name: 'month_count')
  final int monthCount;

  /// Number of Telegram Stars to pay for the Telegram Premium subscription; must be 1000 for 3 months, 1500 for 6 months, and 2500 for 12 months
  @JsonKey(name: 'star_count')
  final int starCount;

  /// Text that will be shown along with the service message about the subscription; 0-128 characters
  final String? text;

  /// Mode for parsing entities in the text. See formatting options for more details. Entities other than "bold", "italic", "underline", "strikethrough", "spoiler", and "custom_emoji" are ignored.
  @JsonKey(name: 'text_parse_mode')
  final String? textParseMode;

  /// A JSON-serialized list of special entities that appear in the gift text. It can be specified instead of text_parse_mode. Entities other than "bold", "italic", "underline", "strikethrough", "spoiler", and "custom_emoji" are ignored.
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Constructs a [GiftPremiumSubscription] instance.
  const GiftPremiumSubscription({
    required this.userId,
    required this.monthCount,
    required this.starCount,
    this.text,
    this.textParseMode,
    this.textEntities,
  });

  /// Creates a [GiftPremiumSubscription] instance from a JSON map.
  factory GiftPremiumSubscription.fromJson(Map<String, dynamic> json) => _$GiftPremiumSubscriptionFromJson(json);

  /// Converts a [GiftPremiumSubscription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiftPremiumSubscriptionToJson(this);
}
