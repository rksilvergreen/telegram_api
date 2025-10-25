part of '../telegram_api.dart';

/// Contains information about the affiliate that received a commission via this transaction.
@JsonSerializable()
class AffiliateInfo {
  /// Optional. The bot or the user that received an affiliate commission if it was received by a bot or a user
  @JsonKey(name: 'affiliate_user')
  final User? affiliateUser;

  /// Optional. The chat that received an affiliate commission if it was received by a chat
  @JsonKey(name: 'affiliate_chat')
  final Chat? affiliateChat;

  /// The number of Telegram Stars received by the affiliate for each 1000 Telegram Stars received by the bot from referred users
  @JsonKey(name: 'commission_per_mille')
  final int commissionPerMille;

  /// Integer amount of Telegram Stars received by the affiliate from the transaction, rounded to 0; can be negative for refunds
  final int amount;

  /// Optional. The number of 1/1000000000 shares of Telegram Stars received by the affiliate; from -999999999 to 999999999; can be negative for refunds
  @JsonKey(name: 'nanostar_amount')
  final int? nanostarAmount;

  /// Constructs a [AffiliateInfo] instance.
  const AffiliateInfo({
    required this.commissionPerMille,
    required this.amount,
    this.affiliateUser,
    this.affiliateChat,
    this.nanostarAmount,
  });

  /// Creates a [AffiliateInfo] instance from a JSON map.
  factory AffiliateInfo.fromJson(Map<String, dynamic> json) => _$AffiliateInfoFromJson(json);

  /// Converts a [AffiliateInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AffiliateInfoToJson(this);
}
