part of '../telegram_api.dart';

/// Changes the username of a managed business account. Requires the can_change_username business bot right. Returns True on success.
@JsonSerializable()
class SetBusinessAccountUsername {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// The new value of the username for the business account; 0-32 characters
  final String? username;

  /// Constructs a [SetBusinessAccountUsername] instance.
  const SetBusinessAccountUsername({required this.businessConnectionId, this.username});

  /// Creates a [SetBusinessAccountUsername] instance from a JSON map.
  factory SetBusinessAccountUsername.fromJson(Map<String, dynamic> json) => _$SetBusinessAccountUsernameFromJson(json);

  /// Converts a [SetBusinessAccountUsername] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetBusinessAccountUsernameToJson(this);
}
