part of '../telegram_api.dart';

/// Represents an issue with the front side of a document. The error is considered resolved when the file with the front side of the document changes.
@JsonSerializable()
class PassportElementErrorFrontSide extends PassportElementError {
  /// Error source, must be front_side
  final String source;

  /// The section of the user's Telegram Passport which has the issue, one of "passport", "driver_license", "identity_card", "internal_passport"
  final String type;

  /// Base64-encoded hash of the file with the front side of the document
  @JsonKey(name: 'file_hash')
  final String fileHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorFrontSide] instance.
  const PassportElementErrorFrontSide({
    required this.source,
    
    required this.fileHash,
    required this.message,
  }) : type = 'passport';

  /// Creates a [PassportElementErrorFrontSide] instance from a JSON map.
  factory PassportElementErrorFrontSide.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorFrontSideFromJson(json);

  /// Converts a [PassportElementErrorFrontSide] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorFrontSideToJson(this);
}
