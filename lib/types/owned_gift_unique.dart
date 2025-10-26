part of '../telegram_api.dart';

/// Describes a unique gift received and owned by a user or a chat.
@JsonSerializable()
class OwnedGiftUnique extends OwnedGift {
  /// Type of the gift, always "unique"
  final String type;

  /// Information about the unique gift
  final UniqueGift gift;

  /// Optional. Unique identifier of the received gift for the bot; for gifts received on behalf of business accounts only
  @JsonKey(name: 'owned_gift_id')
  final String? ownedGiftId;

  /// Optional. Sender of the gift if it is a known user
  @JsonKey(name: 'sender_user')
  final User? senderUser;

  /// Date the gift was sent in Unix time
  @JsonKey(name: 'send_date')
  final int sendDate;

  /// Optional. True, if the gift is displayed on the account's profile page; for gifts received on behalf of business accounts only
  @JsonKey(name: 'is_saved')
  final bool? isSaved;

  /// Optional. True, if the gift can be transferred to another owner; for gifts received on behalf of business accounts only
  @JsonKey(name: 'can_be_transferred')
  final bool? canBeTransferred;

  /// Optional. Number of Telegram Stars that must be paid to transfer the gift; omitted if the bot cannot transfer the gift
  @JsonKey(name: 'transfer_star_count')
  final int? transferStarCount;

  /// Optional. Point in time (Unix timestamp) when the gift can be transferred. If it is in the past, then the gift can be transferred now
  @JsonKey(name: 'next_transfer_date')
  final int? nextTransferDate;

  /// Constructs a [OwnedGiftUnique] instance.
  const OwnedGiftUnique({
    required this.gift,
    required this.sendDate,
    this.ownedGiftId,
    this.senderUser,
    this.isSaved,
    this.canBeTransferred,
    this.transferStarCount,
    this.nextTransferDate,
  }) : type = 'unique';

  /// Creates a [OwnedGiftUnique] instance from a JSON map.
  factory OwnedGiftUnique.fromJson(Map<String, dynamic> json) => _$OwnedGiftUniqueFromJson(json);

  /// Converts a [OwnedGiftUnique] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$OwnedGiftUniqueToJson(this);
}
