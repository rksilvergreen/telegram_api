part of '../telegram_api.dart';

/// Informs a user that some of the Telegram Passport elements they provided contains errors. The user will not be able to re-submit their Passport to you until the errors are fixed (the contents of the field for which you returned the error must change). Returns True on success. Use this if the data submitted by the user doesn't satisfy the standards your service requires for any reason. For example, if a birthday date seems invalid, a submitted document is blurry, a scan shows evidence of tampering, etc. Supply some details in the error message to make sure the user knows how to correct the issues.
@JsonSerializable()
class SetPassportDataErrors {
  /// User identifier
  @JsonKey(name: 'user_id')
  final int userId;

  /// A JSON-serialized array describing the errors
  @PassportElementErrorConverter()
  final List<PassportElementError>errors;

  /// Constructs a [SetPassportDataErrors] instance.
  const SetPassportDataErrors({required this.userId, required this.errors});

  /// Creates a [SetPassportDataErrors] instance from a JSON map.
  factory SetPassportDataErrors.fromJson(Map<String, dynamic> json) => _$SetPassportDataErrorsFromJson(json);

  /// Converts a [SetPassportDataErrors] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetPassportDataErrorsToJson(this);
}
