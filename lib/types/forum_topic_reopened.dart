part of '../telegram_api.dart';

/// This object represents a service message about a forum topic reopened in the chat. Currently holds no information.
@JsonSerializable()
class ForumTopicReopened {
  /// Constructs a [ForumTopicReopened] instance.
  const ForumTopicReopened();

  /// Creates a [ForumTopicReopened] instance from a JSON map.
  factory ForumTopicReopened.fromJson(Map<String, dynamic> json) => _$ForumTopicReopenedFromJson(json);

  /// Converts a [ForumTopicReopened] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForumTopicReopenedToJson(this);
}
