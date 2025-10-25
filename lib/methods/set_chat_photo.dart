part of '../telegram_api.dart';

/// Use this method to set a new profile photo for the chat. Photos can't be changed for private chats. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class SetChatPhoto {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// New chat photo, uploaded using multipart/form-data
  final InputFile photo;

  /// Constructs a [SetChatPhoto] instance.
  const SetChatPhoto({required this.chatId, required this.photo});

  /// Creates a [SetChatPhoto] instance from a JSON map.
  factory SetChatPhoto.fromJson(Map<String, dynamic> json) => _$SetChatPhotoFromJson(json);

  /// Converts a [SetChatPhoto] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatPhotoToJson(this);
}
