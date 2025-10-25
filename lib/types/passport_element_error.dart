part of '../telegram_api.dart';

/// This object represents an error in the Telegram Passport element which was submitted that should be resolved by the user. It should be one of: - PassportElementErrorDataField - PassportElementErrorFrontSide - PassportElementErrorReverseSide - PassportElementErrorSelfie - PassportElementErrorFile - PassportElementErrorFiles - PassportElementErrorTranslationFile - PassportElementErrorTranslationFiles - PassportElementErrorUnspecified
@JsonSerializable()
class PassportElementError {
  /// Constructs a [PassportElementError] instance.
  const PassportElementError();

  /// Creates a [PassportElementError] instance from a JSON map.
  factory PassportElementError.fromJson(Map<String, dynamic> json) => _$PassportElementErrorFromJson(json);

  /// Converts a [PassportElementError] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PassportElementErrorToJson(this);
}
