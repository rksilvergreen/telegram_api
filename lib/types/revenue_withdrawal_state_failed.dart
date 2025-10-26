part of '../telegram_api.dart';

/// The withdrawal failed and the transaction was refunded.
@JsonSerializable()
class RevenueWithdrawalStateFailed extends RevenueWithdrawalState {
  /// Type of the state, always "failed"
  final String type;

  /// Constructs a [RevenueWithdrawalStateFailed] instance.
  const RevenueWithdrawalStateFailed() : type = 'failed';

  /// Creates a [RevenueWithdrawalStateFailed] instance from a JSON map.
  factory RevenueWithdrawalStateFailed.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStateFailedFromJson(json);

  /// Converts a [RevenueWithdrawalStateFailed] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStateFailedToJson(this);
}
