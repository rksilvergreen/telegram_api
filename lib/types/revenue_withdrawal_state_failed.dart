part of '../telegram_api.dart';

/// The withdrawal failed and the transaction was refunded.
@JsonSerializable()
class RevenueWithdrawalStateFailed {
  /// Type of the state, always "failed"
  final String type;

  /// Constructs a [RevenueWithdrawalStateFailed] instance.
  const RevenueWithdrawalStateFailed({required this.type});

  /// Creates a [RevenueWithdrawalStateFailed] instance from a JSON map.
  factory RevenueWithdrawalStateFailed.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStateFailedFromJson(json);

  /// Converts a [RevenueWithdrawalStateFailed] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStateFailedToJson(this);
}
