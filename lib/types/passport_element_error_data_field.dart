part of '../telegram_api.dart';

/// Represents an issue in one of the data fields that was provided by the user. The error is considered resolved when the field's value changes.
@JsonSerializable()
class PassportElementErrorDataField extends PassportElementError {
  /// Error source, must be data
  final String source;

  /// The section of the user's Telegram Passport which has the error, one of "personal_details", "passport", "driver_license", "identity_card", "internal_passport", "address"
  final String type;

  /// Name of the data field which has the error
  @JsonKey(name: 'field_name')
  final String fieldName;

  /// Base64-encoded data hash
  @JsonKey(name: 'data_hash')
  final String dataHash;

  /// Error message
  final String message;

  /// Constructs a [PassportElementErrorDataField] instance.
  const PassportElementErrorDataField({
    required this.source,
    
    required this.fieldName,
    required this.dataHash,
    required this.message,
  }) : type = 'personal_details';

  /// Creates a [PassportElementErrorDataField] instance from a JSON map.
  factory PassportElementErrorDataField.fromJson(Map<String, dynamic> json) =>
      _$PassportElementErrorDataFieldFromJson(json);

  /// Converts a [PassportElementErrorDataField] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$PassportElementErrorDataFieldToJson(this);
}
