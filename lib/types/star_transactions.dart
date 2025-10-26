part of '../telegram_api.dart';

/// Contains a list of Telegram Star transactions.
@JsonSerializable()
class StarTransactions {
  /// The list of transactions
  final List<StarTransaction> transactions;

  /// Constructs a [StarTransactions] instance.
  const StarTransactions({required this.transactions});

  /// Creates a [StarTransactions] instance from a JSON map.
  factory StarTransactions.fromJson(Map<String, dynamic> json) => _$StarTransactionsFromJson(json);

  /// Converts a [StarTransactions] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StarTransactionsToJson(this);
}
