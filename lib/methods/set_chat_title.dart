part of '../telegram_api.dart';

/// Use this method to change the title of a chat. Titles can't be changed for private chats. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class SetChatTitle {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// New chat title, 1-128 characters
  final String title;

  /// Constructs a [SetChatTitle] instance.
  const SetChatTitle({required this.chatId, required this.title});

  /// Creates a [SetChatTitle] instance from a JSON map.
  factory SetChatTitle.fromJson(Map<String, dynamic> json) => _$SetChatTitleFromJson(json);

  /// Converts a [SetChatTitle] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatTitleToJson(this);
}
