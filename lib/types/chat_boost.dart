part of '../telegram_api.dart';

/// This object contains information about a chat boost.
@JsonSerializable()
class ChatBoost {
  /// Unique identifier of the boost
  @JsonKey(name: 'boost_id')
  final String boostId;

  /// Point in time (Unix timestamp) when the chat was boosted
  @JsonKey(name: 'add_date')
  final int addDate;

  /// Point in time (Unix timestamp) when the boost will automatically expire, unless the booster's Telegram Premium subscription is prolonged
  @JsonKey(name: 'expiration_date')
  final int expirationDate;

  /// Source of the added boost
  final ChatBoostSource source;

  /// Constructs a [ChatBoost] instance.
  const ChatBoost({required this.boostId, required this.addDate, required this.expirationDate, required this.source});

  /// Creates a [ChatBoost] instance from a JSON map.
  factory ChatBoost.fromJson(Map<String, dynamic> json) => _$ChatBoostFromJson(json);

  /// Converts a [ChatBoost] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostToJson(this);
}
