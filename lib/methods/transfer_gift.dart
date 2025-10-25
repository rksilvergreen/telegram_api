part of '../telegram_api.dart';

/// Transfers an owned unique gift to another user. Requires the can_transfer_and_upgrade_gifts business bot right. Requires can_transfer_stars business bot right if the transfer is paid. Returns True on success.
@JsonSerializable()
class TransferGift {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the regular gift that should be transferred
  @JsonKey(name: 'owned_gift_id')
  final String ownedGiftId;

  /// Unique identifier of the chat which will own the gift. The chat must be active in the last 24 hours.
  @JsonKey(name: 'new_owner_chat_id')
  final int newOwnerChatId;

  /// The amount of Telegram Stars that will be paid for the transfer from the business account balance. If positive, then the can_transfer_stars business bot right is required.
  @JsonKey(name: 'star_count')
  final int? starCount;

  /// Constructs a [TransferGift] instance.
  const TransferGift({
    required this.businessConnectionId,
    required this.ownedGiftId,
    required this.newOwnerChatId,
    this.starCount,
  });

  /// Creates a [TransferGift] instance from a JSON map.
  factory TransferGift.fromJson(Map<String, dynamic> json) => _$TransferGiftFromJson(json);

  /// Converts a [TransferGift] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransferGiftToJson(this);
}
