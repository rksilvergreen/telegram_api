part of '../telegram_api.dart';

/// This object represents a service message about General forum topic unhidden in the chat. Currently holds no information.
@JsonSerializable()
class GeneralForumTopicUnhidden {
  /// Constructs a [GeneralForumTopicUnhidden] instance.
  const GeneralForumTopicUnhidden();

  /// Creates a [GeneralForumTopicUnhidden] instance from a JSON map.
  factory GeneralForumTopicUnhidden.fromJson(Map<String, dynamic> json) => _$GeneralForumTopicUnhiddenFromJson(json);

  /// Converts a [GeneralForumTopicUnhidden] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GeneralForumTopicUnhiddenToJson(this);
}
