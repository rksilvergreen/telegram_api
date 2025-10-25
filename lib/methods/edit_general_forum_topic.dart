part of '../telegram_api.dart';

/// Use this method to edit the name of the 'General' topic in a forum supergroup chat. The bot must be an administrator in the chat for this to work and must have the can_manage_topics administrator rights. Returns True on success.
@JsonSerializable()
class EditGeneralForumTopic {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// New topic name, 1-128 characters
  final String name;

  /// Constructs a [EditGeneralForumTopic] instance.
  const EditGeneralForumTopic({required this.chatId, required this.name});

  /// Creates a [EditGeneralForumTopic] instance from a JSON map.
  factory EditGeneralForumTopic.fromJson(Map<String, dynamic> json) => _$EditGeneralForumTopicFromJson(json);

  /// Converts a [EditGeneralForumTopic] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditGeneralForumTopicToJson(this);
}
