part of '../telegram_api.dart';

/// This object represents a gift that can be sent by the bot.
@JsonSerializable()
class Gift {
  /// Unique identifier of the gift
  final String id;

  /// The sticker that represents the gift
  final Sticker sticker;

  /// The number of Telegram Stars that must be paid to send the sticker
  @JsonKey(name: 'star_count')
  final int starCount;

  /// Optional. The number of Telegram Stars that must be paid to upgrade the gift to a unique one
  @JsonKey(name: 'upgrade_star_count')
  final int? upgradeStarCount;

  /// Optional. The total number of the gifts of this type that can be sent; for limited gifts only
  @JsonKey(name: 'total_count')
  final int? totalCount;

  /// Optional. The number of remaining gifts of this type that can be sent; for limited gifts only
  @JsonKey(name: 'remaining_count')
  final int? remainingCount;

  /// Optional. Information about the chat that published the gift
  @JsonKey(name: 'publisher_chat')
  final Chat? publisherChat;

  /// Constructs a [Gift] instance.
  const Gift({
    required this.id,
    required this.sticker,
    required this.starCount,
    this.upgradeStarCount,
    this.totalCount,
    this.remainingCount,
    this.publisherChat,
  });

  /// Creates a [Gift] instance from a JSON map.
  factory Gift.fromJson(Map<String, dynamic> json) => _$GiftFromJson(json);

  /// Converts a [Gift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiftToJson(this);
}
