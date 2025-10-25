part of '../telegram_api.dart';

/// Describes a topic of a direct messages chat.
@JsonSerializable()
class DirectMessagesTopic {
  /// Unique identifier of the topic. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'topic_id')
  final int topicId;

  /// Optional. Information about the user that created the topic. Currently, it is always present
  final User? user;

  /// Constructs a [DirectMessagesTopic] instance.
  const DirectMessagesTopic({required this.topicId, this.user});

  /// Creates a [DirectMessagesTopic] instance from a JSON map.
  factory DirectMessagesTopic.fromJson(Map<String, dynamic> json) => _$DirectMessagesTopicFromJson(json);

  /// Converts a [DirectMessagesTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DirectMessagesTopicToJson(this);
}
