part of '../telegram_api.dart';

/// This object represents a boost added to a chat or changed.
@JsonSerializable()
class ChatBoostUpdated {
  /// Chat which was boosted
  final Chat chat;

  /// Information about the chat boost
  final ChatBoost boost;

  /// Constructs a [ChatBoostUpdated] instance.
  const ChatBoostUpdated({required this.chat, required this.boost});

  /// Creates a [ChatBoostUpdated] instance from a JSON map.
  factory ChatBoostUpdated.fromJson(Map<String, dynamic> json) => _$ChatBoostUpdatedFromJson(json);

  /// Converts a [ChatBoostUpdated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBoostUpdatedToJson(this);
}
