part of '../telegram_api.dart';

/// Describes a service message about a unique gift that was sent or received.
@JsonSerializable()
class UniqueGiftInfo {
  /// Information about the gift
  final UniqueGift gift;

  /// Origin of the gift. Currently, either "upgrade" for gifts upgraded from regular gifts, "transfer" for gifts transferred from other users or channels, or "resale" for gifts bought from other users
  final String origin;

  /// Optional. For gifts bought from other users, the price paid for the gift
  @JsonKey(name: 'last_resale_star_count')
  final int? lastResaleStarCount;

  /// Optional. Unique identifier of the received gift for the bot; only present for gifts received on behalf of business accounts
  @JsonKey(name: 'owned_gift_id')
  final String? ownedGiftId;

  /// Optional. Number of Telegram Stars that must be paid to transfer the gift; omitted if the bot cannot transfer the gift
  @JsonKey(name: 'transfer_star_count')
  final int? transferStarCount;

  /// Optional. Point in time (Unix timestamp) when the gift can be transferred. If it is in the past, then the gift can be transferred now
  @JsonKey(name: 'next_transfer_date')
  final int? nextTransferDate;

  /// Constructs a [UniqueGiftInfo] instance.
  const UniqueGiftInfo({
    required this.gift,
    required this.origin,
    this.lastResaleStarCount,
    this.ownedGiftId,
    this.transferStarCount,
    this.nextTransferDate,
  });

  /// Creates a [UniqueGiftInfo] instance from a JSON map.
  factory UniqueGiftInfo.fromJson(Map<String, dynamic> json) => _$UniqueGiftInfoFromJson(json);

  /// Converts a [UniqueGiftInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UniqueGiftInfoToJson(this);
}
