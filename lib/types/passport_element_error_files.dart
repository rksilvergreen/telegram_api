part of '../telegram_api.dart';

/// Represents an issue with a list of scans. The error is considered resolved when the list of files containing the scans changes.
@JsonSerializable()
class PassportElementErrorFiles extends PassportElementError {
  /// Error source, must be files
  final String source;

  /// The section of the user's Telegram Passport which has the issue, one of "utility_bill", "bank_statement", "rental_agreement", "passport_registration", "temporary_registration"
  final String type;

  /// List of base64-encoded file hashes
  @JsonKey(name: 'file_hashes')
  final List<String> fileHashes;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorFiles] instance.
  const PassportElementErrorFiles({
    required this.source,
    
    required this.fileHashes,
    required this.message,
  }) : type = 'utility_bill';

  /// Creates a [PassportElementErrorFiles] instance from a JSON map.
  factory PassportElementErrorFiles.fromJson(Map<String, dynamic> json) => _$PassportElementErrorFilesFromJson(json);

  /// Converts a [PassportElementErrorFiles] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorFilesToJson(this);
}
