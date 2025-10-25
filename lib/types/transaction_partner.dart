part of '../telegram_api.dart';

/// This object describes the source of a transaction, or its recipient for outgoing transactions. Currently, it can be one of - TransactionPartnerUser - TransactionPartnerChat - TransactionPartnerAffiliateProgram - TransactionPartnerFragment - TransactionPartnerTelegramAds - TransactionPartnerTelegramApi - TransactionPartnerOther
@JsonSerializable()
class TransactionPartner {
  /// Constructs a [TransactionPartner] instance.
  const TransactionPartner();

  /// Creates a [TransactionPartner] instance from a JSON map.
  factory TransactionPartner.fromJson(Map<String, dynamic> json) => _$TransactionPartnerFromJson(json);

  /// Converts a [TransactionPartner] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransactionPartnerToJson(this);
}
