part of '../telegram_api.dart';

/// Describes a transaction with an unknown source or recipient.
@JsonSerializable()
class TransactionPartnerOther extends TransactionPartner {
  /// Type of the transaction partner, always "other"
  final String type;

  /// Constructs a [TransactionPartnerOther] instance.
  const TransactionPartnerOther() : type = 'other';

  /// Creates a [TransactionPartnerOther] instance from a JSON map.
  factory TransactionPartnerOther.fromJson(Map<String, dynamic> json) => _$TransactionPartnerOtherFromJson(json);

  /// Converts a [TransactionPartnerOther] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$TransactionPartnerOtherToJson(this);
}
