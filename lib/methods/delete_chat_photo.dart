part of '../telegram_api.dart';

/// Use this method to delete a chat photo. Photos can't be changed for private chats. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class DeleteChatPhoto {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [DeleteChatPhoto] instance.
  const DeleteChatPhoto({required this.chatId});

  /// Creates a [DeleteChatPhoto] instance from a JSON map.
  factory DeleteChatPhoto.fromJson(Map<String, dynamic> json) => _$DeleteChatPhotoFromJson(json);

  /// Converts a [DeleteChatPhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteChatPhotoToJson(this);
}
