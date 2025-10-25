part of '../telegram_api.dart';

/// This object represents a service message about General forum topic hidden in the chat. Currently holds no information.
@JsonSerializable()
class GeneralForumTopicHidden {
  /// Constructs a [GeneralForumTopicHidden] instance.
  const GeneralForumTopicHidden();

  /// Creates a [GeneralForumTopicHidden] instance from a JSON map.
  factory GeneralForumTopicHidden.fromJson(Map<String, dynamic> json) => _$GeneralForumTopicHiddenFromJson(json);

  /// Converts a [GeneralForumTopicHidden] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GeneralForumTopicHiddenToJson(this);
}
