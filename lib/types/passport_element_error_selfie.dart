part of '../telegram_api.dart';

/// Represents an issue with the selfie with a document. The error is considered resolved when the file with the selfie changes.
@JsonSerializable()
class PassportElementErrorSelfie extends PassportElementError {
  /// Error source, must be selfie
  final String source;

  /// The section of the user's Telegram Passport which has the issue, one of "passport", "driver_license", "identity_card", "internal_passport"
  final String type;

  /// Base64-encoded hash of the file with the selfie
  @JsonKey(name: 'file_hash')
  final String fileHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorSelfie] instance.
  const PassportElementErrorSelfie({
    required this.source,
    
    required this.fileHash,
    required this.message,
  }) : type = 'passport';

  /// Creates a [PassportElementErrorSelfie] instance from a JSON map.
  factory PassportElementErrorSelfie.fromJson(Map<String, dynamic> json) => _$PassportElementErrorSelfieFromJson(json);

  /// Converts a [PassportElementErrorSelfie] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorSelfieToJson(this);
}
