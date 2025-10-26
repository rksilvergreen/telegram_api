part of '../telegram_api.dart';

/// Describes a regular gift owned by a user or a chat.
@JsonSerializable()
class OwnedGiftRegular extends OwnedGift {
  /// Type of the gift, always "regular"
  final String type;

  /// Information about the regular gift
  final Gift gift;

  /// Optional. Unique identifier of the gift for the bot; for gifts received on behalf of business accounts only
  @JsonKey(name: 'owned_gift_id')
  final String? ownedGiftId;

  /// Optional. Sender of the gift if it is a known user
  @JsonKey(name: 'sender_user')
  final User? senderUser;

  /// Date the gift was sent in Unix time
  @JsonKey(name: 'send_date')
  final int sendDate;

  /// Optional. Text of the message that was added to the gift
  final String? text;

  /// Optional. Special entities that appear in the text
  final List<MessageEntity>? entities;

  /// Optional. True, if the sender and gift text are shown only to the gift receiver; otherwise, everyone will be able to see them
  @JsonKey(name: 'is_private')
  final bool? isPrivate;

  /// Optional. True, if the gift is displayed on the account's profile page; for gifts received on behalf of business accounts only
  @JsonKey(name: 'is_saved')
  final bool? isSaved;

  /// Optional. True, if the gift can be upgraded to a unique gift; for gifts received on behalf of business accounts only
  @JsonKey(name: 'can_be_upgraded')
  final bool? canBeUpgraded;

  /// Optional. True, if the gift was refunded and isn't available anymore
  @JsonKey(name: 'was_refunded')
  final bool? wasRefunded;

  /// Optional. Number of Telegram Stars that can be claimed by the receiver instead of the gift; omitted if the gift cannot be converted to Telegram Stars
  @JsonKey(name: 'convert_star_count')
  final int? convertStarCount;

  /// Optional. Number of Telegram Stars that were paid by the sender for the ability to upgrade the gift
  @JsonKey(name: 'prepaid_upgrade_star_count')
  final int? prepaidUpgradeStarCount;

  /// Constructs a [OwnedGiftRegular] instance.
  const OwnedGiftRegular({
    required this.gift,
    required this.sendDate,
    this.ownedGiftId,
    this.senderUser,
    this.text,
    this.entities,
    this.isPrivate,
    this.isSaved,
    this.canBeUpgraded,
    this.wasRefunded,
    this.convertStarCount,
    this.prepaidUpgradeStarCount,
  }) : type = 'regular';

  /// Creates a [OwnedGiftRegular] instance from a JSON map.
  factory OwnedGiftRegular.fromJson(Map<String, dynamic> json) => _$OwnedGiftRegularFromJson(json);

  /// Converts a [OwnedGiftRegular] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$OwnedGiftRegularToJson(this);
}
