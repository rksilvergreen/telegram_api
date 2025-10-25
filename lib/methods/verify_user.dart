part of '../telegram_api.dart';

/// Verifies a user on behalf of the organization which is represented by the bot. Returns True on success.
@JsonSerializable()
class VerifyUser {
  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Custom description for the verification; 0-70 characters. Must be empty if the organization isn't allowed to provide a custom verification description.
  @JsonKey(name: 'custom_description')
  final String? customDescription;

  /// Constructs a [VerifyUser] instance.
  const VerifyUser({required this.userId, this.customDescription});

  /// Creates a [VerifyUser] instance from a JSON map.
  factory VerifyUser.fromJson(Map<String, dynamic> json) => _$VerifyUserFromJson(json);

  /// Converts a [VerifyUser] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VerifyUserToJson(this);
}
