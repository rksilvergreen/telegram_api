part of '../telegram_api.dart';

/// Describes a service message about a regular gift that was sent or received.
@JsonSerializable()
class GiftInfo {
  /// Information about the gift
  final Gift gift;

  /// Optional. Unique identifier of the received gift for the bot; only present for gifts received on behalf of business accounts
  @JsonKey(name: 'owned_gift_id')
  final String? ownedGiftId;

  /// Optional. Number of Telegram Stars that can be claimed by the receiver by converting the gift; omitted if conversion to Telegram Stars is impossible
  @JsonKey(name: 'convert_star_count')
  final int? convertStarCount;

  /// Optional. Number of Telegram Stars that were prepaid by the sender for the ability to upgrade the gift
  @JsonKey(name: 'prepaid_upgrade_star_count')
  final int? prepaidUpgradeStarCount;

  /// Optional. True, if the gift can be upgraded to a unique gift
  @JsonKey(name: 'can_be_upgraded')
  final bool? canBeUpgraded;

  /// Optional. Text of the message that was added to the gift
  final String? text;

  /// Optional. Special entities that appear in the text
  final List<MessageEntity>? entities;

  /// Optional. True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
  @JsonKey(name: 'is_private')
  final bool? isPrivate;

  /// Constructs a [GiftInfo] instance.
  const GiftInfo({
    required this.gift,
    this.ownedGiftId,
    this.convertStarCount,
    this.prepaidUpgradeStarCount,
    this.canBeUpgraded,
    this.text,
    this.entities,
    this.isPrivate,
  });

  /// Creates a [GiftInfo] instance from a JSON map.
  factory GiftInfo.fromJson(Map<String, dynamic> json) => _$GiftInfoFromJson(json);

  /// Converts a [GiftInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiftInfoToJson(this);
}
