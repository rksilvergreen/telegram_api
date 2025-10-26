part of '../telegram_api.dart';

/// Represents an issue with the reverse side of a document. The error is considered resolved when the file with reverse side of the document changes.
@JsonSerializable()
class PassportElementErrorReverseSide extends PassportElementError {
  /// Error source, must be reverse_side
  final String source;

  /// The section of the user's Telegram Passport which has the issue, one of "driver_license", "identity_card"
  final String type;

  /// Base64-encoded hash of the file with the reverse side of the document
  @JsonKey(name: 'file_hash')
  final String fileHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorReverseSide] instance.
  const PassportElementErrorReverseSide({
    required this.source,
    
    required this.fileHash,
    required this.message,
  }) : type = 'driver_license';

  /// Creates a [PassportElementErrorReverseSide] instance from a JSON map.
  factory PassportElementErrorReverseSide.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorReverseSideFromJson(json);

  /// Converts a [PassportElementErrorReverseSide] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorReverseSideToJson(this);
}
