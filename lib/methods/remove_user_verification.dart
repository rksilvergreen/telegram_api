part of '../telegram_api.dart';

/// Removes verification from a user who is currently verified on behalf of the organization represented by the bot. Returns True on success.
@JsonSerializable()
class RemoveUserVerification {
  /// Unique identifier of the target user
  @JsonKey(name: 'user_id')
  final int userId;

  /// Constructs a [RemoveUserVerification] instance.
  const RemoveUserVerification({required this.userId});

  /// Creates a [RemoveUserVerification] instance from a JSON map.
  factory RemoveUserVerification.fromJson(Map<String, dynamic> json) => _$RemoveUserVerificationFromJson(json);

  /// Converts a [RemoveUserVerification] instance to a JSON map.
  Map<String, dynamic> toJson() => _$RemoveUserVerificationToJson(this);
}
