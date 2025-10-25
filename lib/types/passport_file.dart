part of '../telegram_api.dart';

/// This object represents a file uploaded to Telegram Passport. Currently all Telegram Passport files are in JPEG format when decrypted and don't exceed 10MB.
@JsonSerializable()
class PassportFile {
  /// Identifier for this file, which can be used to download or reuse the file
  @JsonKey(name: 'file_id')
  final String fileId;

  /// Unique identifier for this file, which is supposed to be the same over time and for different bots. Can't be used to download or reuse the file.
  @JsonKey(name: 'file_unique_id')
  final String fileUniqueId;

  /// File size in bytes
  @JsonKey(name: 'file_size')
  final int fileSize;

  /// Unix time when the file was uploaded
  @JsonKey(name: 'file_date')
  final int fileDate;

  /// Constructs a [PassportFile] instance.
  const PassportFile({
    required this.fileId,
    required this.fileUniqueId,
    required this.fileSize,
    required this.fileDate,
  });

  /// Creates a [PassportFile] instance from a JSON map.
  factory PassportFile.fromJson(Map<String, dynamic> json) => _$PassportFileFromJson(json);

  /// Converts a [PassportFile] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PassportFileToJson(this);
}
