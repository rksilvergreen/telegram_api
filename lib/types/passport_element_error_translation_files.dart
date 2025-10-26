part of '../telegram_api.dart';

/// Represents an issue with the translated version of a document. The error is considered resolved when a file with the document translation change.
@JsonSerializable()
class PassportElementErrorTranslationFiles extends PassportElementError {
  /// Error source, must be translation_files
  final String source;

  /// Type of element of the user's Telegram Passport which has the issue, one of "passport", "driver_license", "identity_card", "internal_passport", "utility_bill", "bank_statement", "rental_agreement", "passport_registration", "temporary_registration"
  final String type;

  /// List of base64-encoded file hashes
  @JsonKey(name: 'file_hashes')
  final List<String> fileHashes;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorTranslationFiles] instance.
  const PassportElementErrorTranslationFiles({
    required this.source,
    
    required this.fileHashes,
    required this.message,
  }) : type = 'passport';

  /// Creates a [PassportElementErrorTranslationFiles] instance from a JSON map.
  factory PassportElementErrorTranslationFiles.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorTranslationFilesFromJson(json);

  /// Converts a [PassportElementErrorTranslationFiles] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorTranslationFilesToJson(this);
}
