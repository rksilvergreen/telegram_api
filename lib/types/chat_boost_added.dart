part of '../telegram_api.dart';

/// This object represents a service message about a user boosting a chat.
@JsonSerializable()
class ChatBoostAdded {
  /// Number of boosts added by the user
  @JsonKey(name: 'boost_count')
  final int boostCount;

  /// Constructs a [ChatBoostAdded] instance.
  const ChatBoostAdded({required this.boostCount});

  /// Creates a [ChatBoostAdded] instance from a JSON map.
  factory ChatBoostAdded.fromJson(Map<String, dynamic> json) => _$ChatBoostAddedFromJson(json);

  /// Converts a [ChatBoostAdded] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostAddedToJson(this);
}
