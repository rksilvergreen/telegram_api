part of '../telegram_api.dart';

/// This object contains information about the users whose identifiers were shared with the bot using a KeyboardButtonRequestUsers button.
@JsonSerializable()
class UsersShared {
  /// Identifier of the request
  @JsonKey(name: 'request_id')
  final int requestId;

  /// Information about users shared with the bot.
  final List<SharedUser> users;

  /// Constructs a [UsersShared] instance.
  const UsersShared({required this.requestId, required this.users});

  /// Creates a [UsersShared] instance from a JSON map.
  factory UsersShared.fromJson(Map<String, dynamic> json) => _$UsersSharedFromJson(json);

  /// Converts a [UsersShared] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UsersSharedToJson(this);
}
