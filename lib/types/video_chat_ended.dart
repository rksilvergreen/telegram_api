part of '../telegram_api.dart';

/// This object represents a service message about a video chat ended in the chat.
@JsonSerializable()
class VideoChatEnded {
  /// Video chat duration in seconds
  final int duration;

  /// Constructs a [VideoChatEnded] instance.
  const VideoChatEnded({required this.duration});

  /// Creates a [VideoChatEnded] instance from a JSON map.
  factory VideoChatEnded.fromJson(Map<String, dynamic> json) => _$VideoChatEndedFromJson(json);

  /// Converts a [VideoChatEnded] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoChatEndedToJson(this);
}
