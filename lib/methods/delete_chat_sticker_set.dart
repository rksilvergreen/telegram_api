part of '../telegram_api.dart';

/// Use this method to delete a group sticker set from a supergroup. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Use the field can_set_sticker_set optionally returned in getChat requests to check if the bot can use this method. Returns True on success.
@JsonSerializable()
class DeleteChatStickerSet {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [DeleteChatStickerSet] instance.
  const DeleteChatStickerSet({required this.chatId});

  /// Creates a [DeleteChatStickerSet] instance from a JSON map.
  factory DeleteChatStickerSet.fromJson(Map<String, dynamic> json) => _$DeleteChatStickerSetFromJson(json);

  /// Converts a [DeleteChatStickerSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteChatStickerSetToJson(this);
}
