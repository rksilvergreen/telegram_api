part of '../telegram_api.dart';

/// This object represents one size of a photo or a file / sticker thumbnail.
@JsonSerializable()
class PhotoSize {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Photo width
  final int width;

  /// Photo height
  final int height;

  /// Optional. File size in bytes
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [PhotoSize] instance.
  const PhotoSize({
    required this.fileId,
    required this.fileUniqueId,
    required this.width,
    required this.height,
    this.fileSize,
  });

  /// Creates a [PhotoSize] instance from a JSON map.
  factory PhotoSize.fromJson(Map<String, dynamic> json) => _$PhotoSizeFromJson(json);

  /// Converts a [PhotoSize] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PhotoSizeToJson(this);
}
