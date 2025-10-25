part of '../telegram_api.dart';

/// The withdrawal succeeded.
@JsonSerializable()
class RevenueWithdrawalStateSucceeded {
  /// Type of the state, always "succeeded"
  final String type;

  /// Date the withdrawal was completed in Unix time
  final int date;

  /// An HTTPS URL that can be used to see transaction details
  final String url;

  /// Constructs a [RevenueWithdrawalStateSucceeded] instance.
  const RevenueWithdrawalStateSucceeded({required this.type, required this.date, required this.url});

  /// Creates a [RevenueWithdrawalStateSucceeded] instance from a JSON map.
  factory RevenueWithdrawalStateSucceeded.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStateSucceededFromJson(json);

  /// Converts a [RevenueWithdrawalStateSucceeded] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStateSucceededToJson(this);
}
