part of '../telegram_api.dart';

/// Represents an issue with one of the files that constitute the translation of a document. The error is considered resolved when the file changes.
@JsonSerializable()
class PassportElementErrorTranslationFile extends PassportElementError {
  /// Error source, must be translation_file
  final String source;

  /// Type of element of the user's Telegram Passport which has the issue, one of "passport", "driver_license", "identity_card", "internal_passport", "utility_bill", "bank_statement", "rental_agreement", "passport_registration", "temporary_registration"
  final String type;

  /// Base64-encoded file hash
  @JsonKey(name: 'file_hash')
  final String fileHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorTranslationFile] instance.
  const PassportElementErrorTranslationFile({
    required this.source,
    
    required this.fileHash,
    required this.message,
  }) : type = 'passport';

  /// Creates a [PassportElementErrorTranslationFile] instance from a JSON map.
  factory PassportElementErrorTranslationFile.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorTranslationFileFromJson(json);

  /// Converts a [PassportElementErrorTranslationFile] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorTranslationFileToJson(this);
}
