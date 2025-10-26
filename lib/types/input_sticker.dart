part of '../telegram_api.dart';

/// This object describes a sticker to be added to a sticker set.
@JsonSerializable()
class InputSticker {
  /// The added sticker. Pass a file_id as a String to send a file that already exists on the Telegram servers, pass an HTTP URL as a String for Telegram to get a file from the Internet, or pass "attach://<file_attach_name>" to upload a new file using multipart/form-data under <file_attach_name> name. Animated and video stickers can't be uploaded via HTTP URL. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final String sticker;

  /// Format of the added sticker, must be one of "static" for a .WEBP or .PNG image, "animated" for a .TGS animation, "video" for a .WEBM video
  final String format;

  /// List of 1-20 emoji associated with the sticker
  @JsonKey(name: 'emoji_list')
  final List<String> emojiList;

  /// Optional. Position where the mask should be placed on faces. For "mask" stickers only.
  @JsonKey(name: 'mask_position')
  final MaskPosition? maskPosition;

  /// Optional. List of 0-20 search keywords for the sticker with total length of up to 64 characters. For "regular" and "custom_emoji" stickers only.
  final List<String>? keywords;

  /// Constructs a [InputSticker] instance.
  const InputSticker({
    required this.sticker,
    required this.format,
    required this.emojiList,
    this.maskPosition,
    this.keywords,
  });

  /// Creates a [InputSticker] instance from a JSON map.
  factory InputSticker.fromJson(Map<String, dynamic> json) => _$InputStickerFromJson(json);

  /// Converts a [InputSticker] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputStickerToJson(this);
}
