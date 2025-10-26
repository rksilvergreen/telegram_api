part of '../telegram_api.dart';

/// This object represents a sticker.
@JsonSerializable()
class Sticker {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Type of the sticker, currently one of "regular", "mask", "custom_emoji". The type of the sticker is independent from its format, which is determined by the fields is_animated and is_video.
  final String type;

  /// Sticker width
  final int width;

  /// Sticker height
  final int height;

  /// True, if the sticker is animated
  @JsonKey(name: 'is_animated')
  final bool isAnimated;

  /// True, if the sticker is a video sticker
  @JsonKey(name: 'is_video')
  final bool isVideo;

  /// Optional. Sticker thumbnail in the .WEBP or .JPG format
  final PhotoSize? thumbnail;

  /// Optional. Emoji associated with the sticker
  final String? emoji;

  /// Optional. Name of the sticker set to which the sticker belongs
  @JsonKey(name: 'set_name')
  final String? setName;

  /// Optional. For premium regular stickers, premium animation for the sticker
  @JsonKey(name: 'premium_animation')
  final File? premiumAnimation;

  /// Optional. For mask stickers, the position where the mask should be placed
  @JsonKey(name: 'mask_position')
  final Map<String, dynamic>? maskPosition;

  /// Optional. For custom emoji stickers, unique identifier of the custom emoji
  @JsonKey(name: 'custom_emoji_id')
  final String? customEmojiId;

  /// Optional. True, if the sticker must be repainted to a text color in messages, the color of the Telegram Premium badge in emoji status, white color on chat photos, or another appropriate color in other places
  @JsonKey(name: 'needs_repainting')
  final bool? needsRepainting;

  /// Optional. File size in bytes
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [Sticker] instance.
  const Sticker({
    required this.fileId,
    required this.fileUniqueId,
    required this.type,
    required this.width,
    required this.height,
    required this.isAnimated,
    required this.isVideo,
    this.thumbnail,
    this.emoji,
    this.setName,
    this.premiumAnimation,
    this.maskPosition,
    this.customEmojiId,
    this.needsRepainting,
    this.fileSize,
  });

  /// Creates a [Sticker] instance from a JSON map.
  factory Sticker.fromJson(Map<String, dynamic> json) => _$StickerFromJson(json);

  /// Converts a [Sticker] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StickerToJson(this);
}
