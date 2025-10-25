part of '../telegram_api.dart';

/// Use this method to set a new group sticker set for a supergroup. The bot must be an administrator in the chat for this to work and must have the appropriate administrator rights. Use the field can_set_sticker_set optionally returned in getChat requests to check if the bot can use this method. Returns True on success.
@JsonSerializable()
class SetChatStickerSet {
  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Name of the sticker set to be set as the group sticker set
  @JsonKey(name: 'sticker_set_name')
  final String stickerSetName;

  /// Constructs a [SetChatStickerSet] instance.
  const SetChatStickerSet({required this.chatId, required this.stickerSetName});

  /// Creates a [SetChatStickerSet] instance from a JSON map.
  factory SetChatStickerSet.fromJson(Map<String, dynamic> json) => _$SetChatStickerSetFromJson(json);

  /// Converts a [SetChatStickerSet] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatStickerSetToJson(this);
}
