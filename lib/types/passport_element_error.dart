part of '../telegram_api.dart';

/// This object represents an error in the Telegram Passport element which was submitted that should be resolved by the user. It should be one of: - PassportElementErrorDataField - PassportElementErrorFrontSide - PassportElementErrorReverseSide - PassportElementErrorSelfie - PassportElementErrorFile - PassportElementErrorFiles - PassportElementErrorTranslationFile - PassportElementErrorTranslationFiles - PassportElementErrorUnspecified
abstract class PassportElementError {
  /// Constructs a [PassportElementError] instance.
  const PassportElementError();

  /// Creates a [PassportElementError] instance from a JSON map.
  factory PassportElementError.fromJson(Map<String, dynamic> json) {
    switch (json['source'] as String) {
      case 'personal_details':
        return PassportElementErrorDataField.fromJson(json);
      case 'passport':
        return PassportElementErrorFrontSide.fromJson(json);
      case 'driver_license':
        return PassportElementErrorReverseSide.fromJson(json);
      case 'identity_card':
        return PassportElementErrorReverseSide.fromJson(json);
      case 'selfie':
        return PassportElementErrorSelfie.fromJson(json);
      case 'utility_bill':
        return PassportElementErrorFile.fromJson(json);
      case 'bank_statement':
        return PassportElementErrorFiles.fromJson(json);
      case 'rental_agreement':
        return PassportElementErrorFiles.fromJson(json);
      case 'passport_registration':
        return PassportElementErrorTranslationFile.fromJson(json);
      case 'temporary_registration':
        return PassportElementErrorTranslationFiles.fromJson(json);
      case 'unspecified':
        return PassportElementErrorUnspecified.fromJson(json);
      default:
        throw ArgumentError('Unknown PassportElementError source: ${json["source"]}');
    }
  }

  /// Converts a [PassportElementError] instance to a JSON map.
  Map<String, dynamic> toJson();
}
