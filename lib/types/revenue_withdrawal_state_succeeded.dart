part of '../telegram_api.dart';

/// The withdrawal succeeded.
@JsonSerializable()
class RevenueWithdrawalStateSucceeded extends RevenueWithdrawalState {
  /// Type of the state, always "succeeded"
  final String type;

  /// Date the withdrawal was completed in Unix time
  final int date;

  /// An HTTPS URL that can be used to see transaction details
  final String url;

  /// Constructs a [RevenueWithdrawalStateSucceeded] instance.
  const RevenueWithdrawalStateSucceeded({ required this.date, required this.url}) : type = 'succeeded';

  /// Creates a [RevenueWithdrawalStateSucceeded] instance from a JSON map.
  factory RevenueWithdrawalStateSucceeded.fromJson(Map<String, dynamic> json) =>
      _$RevenueWithdrawalStateSucceededFromJson(json);

  /// Converts a [RevenueWithdrawalStateSucceeded] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$RevenueWithdrawalStateSucceededToJson(this);
}
