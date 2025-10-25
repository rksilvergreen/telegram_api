part of '../telegram_api.dart';

/// This object represents a service message about a video chat started in the chat. Currently holds no information.
@JsonSerializable()
class VideoChatStarted {
  /// Constructs a [VideoChatStarted] instance.
  const VideoChatStarted();

  /// Creates a [VideoChatStarted] instance from a JSON map.
  factory VideoChatStarted.fromJson(Map<String, dynamic> json) => _$VideoChatStartedFromJson(json);

  /// Converts a [VideoChatStarted] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoChatStartedToJson(this);
}
