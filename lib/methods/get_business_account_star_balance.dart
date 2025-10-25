part of '../telegram_api.dart';

/// Returns the amount of Telegram Stars owned by a managed business account. Requires the can_view_gifts_and_stars business bot right. Returns StarAmount on success.
@JsonSerializable()
class GetBusinessAccountStarBalance {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Constructs a [GetBusinessAccountStarBalance] instance.
  const GetBusinessAccountStarBalance({required this.businessConnectionId});

  /// Creates a [GetBusinessAccountStarBalance] instance from a JSON map.
  factory GetBusinessAccountStarBalance.fromJson(Map<String, dynamic> json) =>
      _$GetBusinessAccountStarBalanceFromJson(json);

  /// Converts a [GetBusinessAccountStarBalance] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetBusinessAccountStarBalanceToJson(this);
}
