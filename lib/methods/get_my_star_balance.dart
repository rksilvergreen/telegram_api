part of '../telegram_api.dart';

/// A method to get the current Telegram Stars balance of the bot. Requires no parameters. On success, returns a StarAmount object.
@JsonSerializable()
class GetMyStarBalance {
  /// Constructs a [GetMyStarBalance] instance.
  const GetMyStarBalance();

  /// Creates a [GetMyStarBalance] instance from a JSON map.
  factory GetMyStarBalance.fromJson(Map<String, dynamic> json) => _$GetMyStarBalanceFromJson(json);

  /// Converts a [GetMyStarBalance] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMyStarBalanceToJson(this);
}
