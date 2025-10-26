part of '../telegram_api.dart';

/// This object represents an audio file to be treated as music by the Telegram clients.
@JsonSerializable()
class Audio {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Duration of the audio in seconds as defined by the sender
  final int duration;

  /// Optional. Performer of the audio as defined by the sender or by audio tags
  final String? performer;

  /// Optional. Title of the audio as defined by the sender or by audio tags
  final String? title;

  /// Optional. Original filename as defined by the sender
  @JsonKey(name: 'file_name')
  final String? fileName;

  /// Optional. MIME type of the file as defined by the sender
  @JsonKey(name: 'mime_type')
  final String? mimeType;

  /// Optional. File size in bytes. It can be bigger than 2^31 and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this value.
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Optional. Thumbnail of the album cover to which the music file belongs
  final PhotoSize? thumbnail;

  /// Constructs a [Audio] instance.
  const Audio({
    required this.fileId,
    required this.fileUniqueId,
    required this.duration,
    this.performer,
    this.title,
    this.fileName,
    this.mimeType,
    this.fileSize,
    this.thumbnail,
  });

  /// Creates a [Audio] instance from a JSON map.
  factory Audio.fromJson(Map<String, dynamic> json) => _$AudioFromJson(json);

  /// Converts a [Audio] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AudioToJson(this);
}
