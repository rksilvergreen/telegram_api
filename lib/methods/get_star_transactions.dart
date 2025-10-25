part of '../telegram_api.dart';

/// Returns the bot's Telegram Star transactions in chronological order. On success, returns a StarTransactions object.
@JsonSerializable()
class GetStarTransactions {
  /// Number of transactions to skip in the response
  final int? offset;

  /// The maximum number of transactions to be retrieved. Values between 1-100 are accepted. Defaults to 100.
  final int? limit;

  /// Constructs a [GetStarTransactions] instance.
  const GetStarTransactions({this.offset, this.limit});

  /// Creates a [GetStarTransactions] instance from a JSON map.
  factory GetStarTransactions.fromJson(Map<String, dynamic> json) => _$GetStarTransactionsFromJson(json);

  /// Converts a [GetStarTransactions] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetStarTransactionsToJson(this);
}
