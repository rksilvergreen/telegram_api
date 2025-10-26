part of '../telegram_api.dart';

/// This object represents a general file (as opposed to photos, voice messages and audio files).
@JsonSerializable()
class Document {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Optional. Document thumbnail as defined by the sender
  final PhotoSize? thumbnail;

  /// Optional. Original filename as defined by the sender
  @JsonKey(name: 'file_name')
  final String? fileName;

  /// Optional. MIME type of the file as defined by the sender
  @JsonKey(name: 'mime_type')
  final String? mimeType;

  /// Optional. File size in bytes. It can be bigger than 2^31 and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this value.
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [Document] instance.
  const Document({
    required this.fileId,
    required this.fileUniqueId,
    this.thumbnail,
    this.fileName,
    this.mimeType,
    this.fileSize,
  });

  /// Creates a [Document] instance from a JSON map.
  factory Document.fromJson(Map<String, dynamic> json) => _$DocumentFromJson(json);

  /// Converts a [Document] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DocumentToJson(this);
}
