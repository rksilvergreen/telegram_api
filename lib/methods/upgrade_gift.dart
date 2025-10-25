part of '../telegram_api.dart';

/// Upgrades a given regular gift to a unique gift. Requires the can_transfer_and_upgrade_gifts business bot right. Additionally requires the can_transfer_stars business bot right if the upgrade is paid. Returns True on success.
@JsonSerializable()
class UpgradeGift {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the regular gift that should be upgraded to a unique one
  @JsonKey(name: 'owned_gift_id')
  final String ownedGiftId;

  /// Pass True to keep the original gift text, sender and receiver in the upgraded gift
  @JsonKey(name: 'keep_original_details')
  final bool? keepOriginalDetails;

  /// The amount of Telegram Stars that will be paid for the upgrade from the business account balance. If gift.prepaid_upgrade_star_count > 0, then pass 0, otherwise, the can_transfer_stars business bot right is required and gift.upgrade_star_count must be passed.
  @JsonKey(name: 'star_count')
  final int? starCount;

  /// Constructs a [UpgradeGift] instance.
  const UpgradeGift({
    required this.businessConnectionId,
    required this.ownedGiftId,
    this.keepOriginalDetails,
    this.starCount,
  });

  /// Creates a [UpgradeGift] instance from a JSON map.
  factory UpgradeGift.fromJson(Map<String, dynamic> json) => _$UpgradeGiftFromJson(json);

  /// Converts a [UpgradeGift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UpgradeGiftToJson(this);
}
