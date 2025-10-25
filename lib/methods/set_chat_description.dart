part of '../telegram_api.dart';

/// Use this method to change the description of a group, a supergroup or a channel. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class SetChatDescription {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// New chat description, 0-255 characters
  final String? description;

  /// Constructs a [SetChatDescription] instance.
  const SetChatDescription({required this.chatId, this.description});

  /// Creates a [SetChatDescription] instance from a JSON map.
  factory SetChatDescription.fromJson(Map<String, dynamic> json) => _$SetChatDescriptionFromJson(json);

  /// Converts a [SetChatDescription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatDescriptionToJson(this);
}
