part of '../telegram_api.dart';

/// Describes Telegram Passport data shared with the bot by the user.
@JsonSerializable()
class PassportData {
  /// Array with information about documents and other Telegram Passport elements that was shared with the bot
  final List<EncryptedPassportElement> data;

  /// Encrypted credentials required to decrypt the data
  final EncryptedCredentials credentials;

  /// Constructs a [PassportData] instance.
  const PassportData({required this.data, required this.credentials});

  /// Creates a [PassportData] instance from a JSON map.
  factory PassportData.fromJson(Map<String, dynamic> json) => _$PassportDataFromJson(json);

  /// Converts a [PassportData] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PassportDataToJson(this);
}
