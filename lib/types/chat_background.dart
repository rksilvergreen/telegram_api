part of '../telegram_api.dart';

/// This object represents a chat background.
@JsonSerializable()
class ChatBackground {
  /// Type of the background
  final BackgroundType type;

  /// Constructs a [ChatBackground] instance.
  const ChatBackground({required this.type});

  /// Creates a [ChatBackground] instance from a JSON map.
  factory ChatBackground.fromJson(Map<String, dynamic> json) => _$ChatBackgroundFromJson(json);

  /// Converts a [ChatBackground] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatBackgroundToJson(this);
}
