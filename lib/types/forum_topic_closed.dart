part of '../telegram_api.dart';

/// This object represents a service message about a forum topic closed in the chat. Currently holds no information.
@JsonSerializable()
class ForumTopicClosed {
  /// Constructs a [ForumTopicClosed] instance.
  const ForumTopicClosed();

  /// Creates a [ForumTopicClosed] instance from a JSON map.
  factory ForumTopicClosed.fromJson(Map<String, dynamic> json) => _$ForumTopicClosedFromJson(json);

  /// Converts a [ForumTopicClosed] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForumTopicClosedToJson(this);
}
