part of '../telegram_api.dart';

/// Describes a transaction with an unknown source or recipient.
@JsonSerializable()
class TransactionPartnerOther {
  /// Type of the transaction partner, always "other"
  final String type;

  /// Constructs a [TransactionPartnerOther] instance.
  const TransactionPartnerOther({required this.type});

  /// Creates a [TransactionPartnerOther] instance from a JSON map.
  factory TransactionPartnerOther.fromJson(Map<String, dynamic> json) => _$TransactionPartnerOtherFromJson(json);

  /// Converts a [TransactionPartnerOther] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransactionPartnerOtherToJson(this);
}
