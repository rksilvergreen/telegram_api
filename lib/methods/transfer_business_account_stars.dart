part of '../telegram_api.dart';

/// Transfers Telegram Stars from the business account balance to the bot's balance. Requires the can_transfer_stars business bot right. Returns True on success.
@JsonSerializable()
class TransferBusinessAccountStars {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Number of Telegram Stars to transfer; 1-10000
  @JsonKey(name: 'star_count')
  final int starCount;

  /// Constructs a [TransferBusinessAccountStars] instance.
  const TransferBusinessAccountStars({required this.businessConnectionId, required this.starCount});

  /// Creates a [TransferBusinessAccountStars] instance from a JSON map.
  factory TransferBusinessAccountStars.fromJson(Map<String, dynamic> json) =>
      _$TransferBusinessAccountStarsFromJson(json);

  /// Converts a [TransferBusinessAccountStars] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransferBusinessAccountStarsToJson(this);
}
