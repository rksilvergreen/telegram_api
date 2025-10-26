part of '../telegram_api.dart';

/// This object represents a boost removed from a chat.
@JsonSerializable()
class ChatBoostRemoved {
  /// Chat which was boosted
  final Chat chat;

  /// Unique identifier of the boost
  @JsonKey(name: 'boost_id')
  final String boostId;

  /// Point in time (Unix timestamp) when the boost was removed
  @JsonKey(name: 'remove_date')
  final int removeDate;

  /// Source of the removed boost
  final ChatBoostSource source;

  /// Constructs a [ChatBoostRemoved] instance.
  const ChatBoostRemoved({required this.chat, required this.boostId, required this.removeDate, required this.source});

  /// Creates a [ChatBoostRemoved] instance from a JSON map.
  factory ChatBoostRemoved.fromJson(Map<String, dynamic> json) => _$ChatBoostRemovedFromJson(json);

  /// Converts a [ChatBoostRemoved] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostRemovedToJson(this);
}
