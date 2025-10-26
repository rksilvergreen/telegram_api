part of '../telegram_api.dart';

/// Describes documents or other Telegram Passport elements shared with the bot by the user.
@JsonSerializable()
class EncryptedPassportElement {
  /// Element type. One of "personal_details", "passport", "driver_license", "identity_card", "internal_passport", "address", "utility_bill", "bank_statement", "rental_agreement", "passport_registration", "temporary_registration", "phone_number", "email".
  final String type;

  /// Optional. Base64-encoded encrypted Telegram Passport element data provided by the user; available only for "personal_details", "passport", "driver_license", "identity_card", "internal_passport" and "address" types. Can be decrypted and verified using the accompanying EncryptedCredentials.
  final String? data;

  /// Optional. User's verified phone number; available only for "phone_number" type
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;

  /// Optional. User's verified email address; available only for "email" type
  final String? email;

  /// Optional. Array of encrypted files with documents provided by the user; available only for "utility_bill", "bank_statement", "rental_agreement", "passport_registration" and "temporary_registration" types. Files can be decrypted and verified using the accompanying EncryptedCredentials.
  final List<Map<String, dynamic>>? files;

  /// Optional. Encrypted file with the front side of the document, provided by the user; available only for "passport", "driver_license", "identity_card" and "internal_passport". The file can be decrypted and verified using the accompanying EncryptedCredentials.
  @JsonKey(name: 'front_side')
  final Map<String, dynamic>? frontSide;

  /// Optional. Encrypted file with the reverse side of the document, provided by the user; available only for "driver_license" and "identity_card". The file can be decrypted and verified using the accompanying EncryptedCredentials.
  @JsonKey(name: 'reverse_side')
  final Map<String, dynamic>? reverseSide;

  /// Optional. Encrypted file with the selfie of the user holding a document, provided by the user; available if requested for "passport", "driver_license", "identity_card" and "internal_passport". The file can be decrypted and verified using the accompanying EncryptedCredentials.
  final PassportFile? selfie;

  /// Optional. Array of encrypted files with translated versions of documents provided by the user; available if requested for "passport", "driver_license", "identity_card", "internal_passport", "utility_bill", "bank_statement", "rental_agreement", "passport_registration" and "temporary_registration" types. Files can be decrypted and verified using the accompanying EncryptedCredentials.
  final List<Map<String, dynamic>>? translation;

  /// Base64-encoded element hash for using in PassportElementErrorUnspecified
  final String hash;

  /// Constructs a [EncryptedPassportElement] instance.
  const EncryptedPassportElement({
    required this.type,
    required this.hash,
    this.data,
    this.phoneNumber,
    this.email,
    this.files,
    this.frontSide,
    this.reverseSide,
    this.selfie,
    this.translation,
  });

  /// Creates a [EncryptedPassportElement] instance from a JSON map.
  factory EncryptedPassportElement.fromJson(Map<String, dynamic> json) => _$EncryptedPassportElementFromJson(json);

  /// Converts a [EncryptedPassportElement] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EncryptedPassportElementToJson(this);
}
