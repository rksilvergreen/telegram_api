part of '../telegram_api.dart';

/// This object describes the state of a revenue withdrawal operation. Currently, it can be one of - RevenueWithdrawalStatePending - RevenueWithdrawalStateSucceeded - RevenueWithdrawalStateFailed
@JsonSerializable()
class RevenueWithdrawalState {
  /// Constructs a [RevenueWithdrawalState] instance.
  const RevenueWithdrawalState();

  /// Creates a [RevenueWithdrawalState] instance from a JSON map.
  factory RevenueWithdrawalState.fromJson(Map<String, dynamic> json) => _$RevenueWithdrawalStateFromJson(json);

  /// Converts a [RevenueWithdrawalState] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStateToJson(this);
}
