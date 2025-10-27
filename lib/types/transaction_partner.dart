part of '../telegram_api.dart';

/// This object describes the source of a transaction, or its recipient for outgoing transactions. Currently, it can be one of - TransactionPartnerUser - TransactionPartnerChat - TransactionPartnerAffiliateProgram - TransactionPartnerFragment - TransactionPartnerTelegramAds - TransactionPartnerTelegramApi - TransactionPartnerOther
abstract class TransactionPartner {
  /// Constructs a [TransactionPartner] instance.
  const TransactionPartner();

  /// Creates a [TransactionPartner] instance from a JSON map.
  factory TransactionPartner.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'user':
        return TransactionPartnerUser.fromJson(json);
      case 'chat':
        return TransactionPartnerChat.fromJson(json);
      case 'affiliate_program':
        return TransactionPartnerAffiliateProgram.fromJson(json);
      case 'fragment':
        return TransactionPartnerFragment.fromJson(json);
      case 'telegram_ads':
        return TransactionPartnerTelegramAds.fromJson(json);
      case 'telegram_api':
        return TransactionPartnerTelegramApi.fromJson(json);
      case 'other':
        return TransactionPartnerOther.fromJson(json);
      default:
        throw ArgumentError('Unknown TransactionPartner type: ${json["type"]}');
    }
  }

  /// Converts a [TransactionPartner] instance to a JSON map.
  Map<String, dynamic> toJson();
}
