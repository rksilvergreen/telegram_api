part of '../telegram_api.dart';

/// This object represents a video file.
@JsonSerializable()
class Video {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Video width as defined by the sender
  final int width;

  /// Video height as defined by the sender
  final int height;

  /// Duration of the video in seconds as defined by the sender
  final int duration;

  /// Optional. Video thumbnail
  final PhotoSize? thumbnail;

  /// Optional. Available sizes of the cover of the video in the message
  final List<Map<String, dynamic>>? cover;

  /// Optional. Timestamp in seconds from which the video will play in the message
  @JsonKey(name: 'start_timestamp')
  final int? startTimestamp;

  /// Optional. Original filename as defined by the sender
  @JsonKey(name: 'file_name')
  final String? fileName;

  /// Optional. MIME type of the file as defined by the sender
  @JsonKey(name: 'mime_type')
  final String? mimeType;

  /// Optional. File size in bytes. It can be bigger than 2^31 and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this value.
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [Video] instance.
  const Video({
    required this.fileId,
    required this.fileUniqueId,
    required this.width,
    required this.height,
    required this.duration,
    this.thumbnail,
    this.cover,
    this.startTimestamp,
    this.fileName,
    this.mimeType,
    this.fileSize,
  });

  /// Creates a [Video] instance from a JSON map.
  factory Video.fromJson(Map<String, dynamic> json) => _$VideoFromJson(json);

  /// Converts a [Video] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoToJson(this);
}
