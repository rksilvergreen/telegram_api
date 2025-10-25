part of '../telegram_api.dart';

/// The withdrawal is in progress.
@JsonSerializable()
class RevenueWithdrawalStatePending {
  /// Type of the state, always "pending"
  final String type;

  /// Constructs a [RevenueWithdrawalStatePending] instance.
  const RevenueWithdrawalStatePending({required this.type});

  /// Creates a [RevenueWithdrawalStatePending] instance from a JSON map.
  factory RevenueWithdrawalStatePending.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStatePendingFromJson(json);

  /// Converts a [RevenueWithdrawalStatePending] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStatePendingToJson(this);
}
