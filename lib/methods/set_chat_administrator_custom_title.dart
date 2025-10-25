part of '../telegram_api.dart';

/// Use this method to set a custom title for an administrator in a supergroup promoted by the bot. Returns True on success.
@JsonSerializable()
class SetChatAdministratorCustomTitle {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// New custom title for the administrator; 0-16 characters, emoji are not allowed
  @JsonKey(name: 'custom_title')
  final String customTitle;

  /// Constructs a [SetChatAdministratorCustomTitle] instance.
  const SetChatAdministratorCustomTitle({required this.chatId, required this.userId, required this.customTitle});

  /// Creates a [SetChatAdministratorCustomTitle] instance from a JSON map.
  factory SetChatAdministratorCustomTitle.fromJson(Map<String, dynamic> json) =>
      _$SetChatAdministratorCustomTitleFromJson(json);

  /// Converts a [SetChatAdministratorCustomTitle] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatAdministratorCustomTitleToJson(this);
}
