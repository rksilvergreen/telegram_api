part of '../telegram_api.dart';

/// Use this method to upload a file with a sticker for later use in the createNewStickerSet, addStickerToSet, or replaceStickerInSet methods (the file can be used multiple times). Returns the uploaded File on success.
@JsonSerializable()
class UploadStickerFile {
  /// User identifier of sticker file owner
  @JsonKey(name: 'user_id')
  final int userId;

  /// A file with the sticker in .WEBP, .PNG, .TGS, or .WEBM format. See https://core.telegram.org/stickers for technical requirements. More information on Sending Files: https://core.telegram.org/bots/api#sending-files
  final InputFile sticker;

  /// Format of the sticker, must be one of "static", "animated", "video"
  @JsonKey(name: 'sticker_format')
  final String stickerFormat;

  /// Constructs a [UploadStickerFile] instance.
  const UploadStickerFile({required this.userId, required this.sticker, required this.stickerFormat});

  /// Creates a [UploadStickerFile] instance from a JSON map.
  factory UploadStickerFile.fromJson(Map<String, dynamic> json) => _$UploadStickerFileFromJson(json);

  /// Converts a [UploadStickerFile] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UploadStickerFileToJson(this);
}
