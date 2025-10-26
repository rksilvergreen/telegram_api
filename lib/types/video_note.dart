part of '../telegram_api.dart';

/// This object represents a video message (available in Telegram apps as of v.4.0).
@JsonSerializable()
class VideoNote {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Video width and height (diameter of the video message) as defined by the sender
  final int length;

  /// Duration of the video in seconds as defined by the sender
  final int duration;

  /// Optional. Video thumbnail
  final PhotoSize? thumbnail;

  /// Optional. File size in bytes
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [VideoNote] instance.
  const VideoNote({
    required this.fileId,
    required this.fileUniqueId,
    required this.length,
    required this.duration,
    this.thumbnail,
    this.fileSize,
  });

  /// Creates a [VideoNote] instance from a JSON map.
  factory VideoNote.fromJson(Map<String, dynamic> json) => _$VideoNoteFromJson(json);

  /// Converts a [VideoNote] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VideoNoteToJson(this);
}
