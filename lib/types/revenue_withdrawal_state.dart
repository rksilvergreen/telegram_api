part of '../telegram_api.dart';

/// This object describes the state of a revenue withdrawal operation. Currently, it can be one of - RevenueWithdrawalStatePending - RevenueWithdrawalStateSucceeded - RevenueWithdrawalStateFailed
abstract class RevenueWithdrawalState {
  /// Constructs a [RevenueWithdrawalState] instance.
  const RevenueWithdrawalState();

  /// Creates a [RevenueWithdrawalState] instance from a JSON map.
  factory RevenueWithdrawalState.fromJson(Map<String, dynamic> json) {
    switch (json['status'] as String) {
      case 'pending':
        return RevenueWithdrawalStatePending.fromJson(json);
      case 'succeeded':
        return RevenueWithdrawalStateSucceeded.fromJson(json);
      case 'failed':
        return RevenueWithdrawalStateFailed.fromJson(json);
      default:
        throw ArgumentError('Unknown RevenueWithdrawalState status: ${json["status"]}');
    }
  }

  /// Converts a [RevenueWithdrawalState] instance to a JSON map.
  Map<String, dynamic> toJson();
}
