part of '../telegram_api.dart';

/// Represents an issue in an unspecified place. The error is considered resolved when new data is added.
@JsonSerializable()
class PassportElementErrorUnspecified extends PassportElementError {
  /// Error source, must be unspecified
  final String source;

  /// Type of element of the user's Telegram Passport which has the issue
  final String type;

  /// Base64-encoded element hash
  @JsonKey(name: 'element_hash')
  final String elementHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorUnspecified] instance.
  const PassportElementErrorUnspecified({
    required this.source,
    required this.type,
    required this.elementHash,
    required this.message,
  });

  /// Creates a [PassportElementErrorUnspecified] instance from a JSON map.
  factory PassportElementErrorUnspecified.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorUnspecifiedFromJson(json);

  /// Converts a [PassportElementErrorUnspecified] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorUnspecifiedToJson(this);
}
