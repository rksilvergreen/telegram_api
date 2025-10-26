part of '../telegram_api.dart';

/// Represents an issue with a document scan. The error is considered resolved when the file with the document scan changes.
@JsonSerializable()
class PassportElementErrorFile extends PassportElementError {
  /// Error source, must be file
  final String source;

  /// The section of the user's Telegram Passport which has the issue, one of "utility_bill", "bank_statement", "rental_agreement", "passport_registration", "temporary_registration"
  final String type;

  /// Base64-encoded file hash
  @JsonKey(name: 'file_hash')
  final String fileHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorFile] instance.
  const PassportElementErrorFile({
    required this.source,
    
    required this.fileHash,
    required this.message,
  }) : type = 'utility_bill';

  /// Creates a [PassportElementErrorFile] instance from a JSON map.
  factory PassportElementErrorFile.fromJson(Map<String, dynamic> json) => _$PassportElementErrorFileFromJson(json);

  /// Converts a [PassportElementErrorFile] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorFileToJson(this);
}
