part of '../telegram_api.dart';

/// Describes a withdrawal transaction with Fragment.
@JsonSerializable()
class TransactionPartnerFragment {
  /// Type of the transaction partner, always "fragment"
  final String type;

  /// Optional. State of the transaction if the transaction is outgoing
  @JsonKey(name: 'withdrawal_state')
  final RevenueWithdrawalState? withdrawalState;

  /// Constructs a [TransactionPartnerFragment] instance.
  const TransactionPartnerFragment({required this.type, this.withdrawalState});

  /// Creates a [TransactionPartnerFragment] instance from a JSON map.
  factory TransactionPartnerFragment.fromJson(Map<String, dynamic> json) => _$TransactionPartnerFragmentFromJson(json);

  /// Converts a [TransactionPartnerFragment] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransactionPartnerFragmentToJson(this);
}
