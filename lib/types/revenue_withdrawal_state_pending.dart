part of '../telegram_api.dart';

/// The withdrawal is in progress.
@JsonSerializable()
class RevenueWithdrawalStatePending extends RevenueWithdrawalState {
  /// Type of the state, always "pending"
  final String type;

  /// Constructs a [RevenueWithdrawalStatePending] instance.
  const RevenueWithdrawalStatePending() : type = 'pending';

  /// Creates a [RevenueWithdrawalStatePending] instance from a JSON map.
  factory RevenueWithdrawalStatePending.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStatePendingFromJson(json);

  /// Converts a [RevenueWithdrawalStatePending] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStatePendingToJson(this);
}
