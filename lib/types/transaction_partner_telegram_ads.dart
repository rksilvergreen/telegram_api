part of '../telegram_api.dart';

/// Describes a withdrawal transaction to the Telegram Ads platform.
@JsonSerializable()
class TransactionPartnerTelegramAds {
  /// Type of the transaction partner, always "telegram_ads"
  final String type;

  /// Constructs a [TransactionPartnerTelegramAds] instance.
  const TransactionPartnerTelegramAds({required this.type});

  /// Creates a [TransactionPartnerTelegramAds] instance from a JSON map.
  factory TransactionPartnerTelegramAds.fromJson(Map<String, dynamic> json) =>
      _$TransactionPartnerTelegramAdsFromJson(json);

  /// Converts a [TransactionPartnerTelegramAds] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransactionPartnerTelegramAdsToJson(this);
}
