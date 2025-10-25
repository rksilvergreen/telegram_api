part of '../telegram_api.dart';

/// This object represents a service message about a video chat scheduled in the chat.
@JsonSerializable()
class VideoChatScheduled {
  /// Point in time (Unix timestamp) when the video chat is supposed to be started by a chat administrator
  @JsonKey(name: 'start_date')
  final int startDate;

  /// Constructs a [VideoChatScheduled] instance.
  const VideoChatScheduled({required this.startDate});

  /// Creates a [VideoChatScheduled] instance from a JSON map.
  factory VideoChatScheduled.fromJson(Map<String, dynamic> json) => _$VideoChatScheduledFromJson(json);

  /// Converts a [VideoChatScheduled] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoChatScheduledToJson(this);
}
