part of '../telegram_api.dart';

/// This object describes the types of gifts that can be gifted to a user or a chat.
@JsonSerializable()
class AcceptedGiftTypes {
  /// True, if unlimited regular gifts are accepted
  @JsonKey(name: 'unlimited_gifts')
  final bool unlimitedGifts;

  /// True, if limited regular gifts are accepted
  @JsonKey(name: 'limited_gifts')
  final bool limitedGifts;

  /// True, if unique gifts or gifts that can be upgraded to unique for free are accepted
  @JsonKey(name: 'unique_gifts')
  final bool uniqueGifts;

  /// True, if a Telegram Premium subscription is accepted
  @JsonKey(name: 'premium_subscription')
  final bool premiumSubscription;

  /// Constructs a [AcceptedGiftTypes] instance.
  const AcceptedGiftTypes({
    required this.unlimitedGifts,
    required this.limitedGifts,
    required this.uniqueGifts,
    required this.premiumSubscription,
  });

  /// Creates a [AcceptedGiftTypes] instance from a JSON map.
  factory AcceptedGiftTypes.fromJson(Map<String, dynamic> json) => _$AcceptedGiftTypesFromJson(json);

  /// Converts a [AcceptedGiftTypes] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AcceptedGiftTypesToJson(this);
}
