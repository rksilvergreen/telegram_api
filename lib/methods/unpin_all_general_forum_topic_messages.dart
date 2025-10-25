part of '../telegram_api.dart';

/// Use this method to clear the list of pinned messages in a General forum topic. The bot must be an administrator in the chat for this to work and must have the can_pin_messages administrator right in the supergroup. Returns True on success.
@JsonSerializable()
class UnpinAllGeneralForumTopicMessages {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [UnpinAllGeneralForumTopicMessages] instance.
  const UnpinAllGeneralForumTopicMessages({required this.chatId});

  /// Creates a [UnpinAllGeneralForumTopicMessages] instance from a JSON map.
  factory UnpinAllGeneralForumTopicMessages.fromJson(Map<String, dynamic> json) =>
      _$UnpinAllGeneralForumTopicMessagesFromJson(json);

  /// Converts a [UnpinAllGeneralForumTopicMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnpinAllGeneralForumTopicMessagesToJson(this);
}
