part of '../telegram_api.dart';

/// This object represents a voice note.
@JsonSerializable()
class Voice {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// Duration of the audio in seconds as defined by the sender
  final int duration;

  /// Optional. MIME type of the file as defined by the sender
  @JsonKey(name: 'mime_type')
  final String? mimeType;

  /// Optional. File size in bytes. It can be bigger than 2^31 and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this value.
  @JsonKey(name: 'file_size')
  final int? fileSize;

  /// Constructs a [Voice] instance.
  const Voice({required this.fileId, required this.fileUniqueId, required this.duration, this.mimeType, this.fileSize});

  /// Creates a [Voice] instance from a JSON map.
  factory Voice.fromJson(Map<String, dynamic> json) => _$VoiceFromJson(json);

  /// Converts a [Voice] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VoiceToJson(this);
}
