part of '../telegram_api.dart';

/// Describes data required for decrypting and authenticating EncryptedPassportElement. See the Telegram Passport Documentation for a complete description of the data decryption and authentication processes.
@JsonSerializable()
class EncryptedCredentials {
  /// Base64-encoded encrypted JSON-serialized data with unique user's payload, data hashes and secrets required for EncryptedPassportElement decryption and authentication
  final String data;

  /// Base64-encoded data hash for data authentication
  final String hash;

  /// Base64-encoded secret, encrypted with the bot's public RSA key, required for data decryption
  final String secret;

  /// Constructs a [EncryptedCredentials] instance.
  const EncryptedCredentials({required this.data, required this.hash, required this.secret});

  /// Creates a [EncryptedCredentials] instance from a JSON map.
  factory EncryptedCredentials.fromJson(Map<String, dynamic> json) => _$EncryptedCredentialsFromJson(json);

  /// Converts a [EncryptedCredentials] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EncryptedCredentialsToJson(this);
}
