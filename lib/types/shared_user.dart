part of '../telegram_api.dart';

/// This object contains information about a user that was shared with the bot using a KeyboardButtonRequestUsers button.
@JsonSerializable()
class SharedUser {
  /// Identifier of the shared user. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so 64-bit integers or double-precision float types are safe for storing these identifiers. The bot may not have access to the user and could be unable to use this identifier, unless the user is already known to the bot by some other means.
  @JsonKey(name: 'user_id')
  final int userId;

  /// Optional. First name of the user, if the name was requested by the bot
  @JsonKey(name: 'first_name')
  final String? firstName;

  /// Optional. Last name of the user, if the name was requested by the bot
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. Username of the user, if the username was requested by the bot
  final String? username;

  /// Optional. Available sizes of the chat photo, if the photo was requested by the bot
  final List<PhotoSize>? photo;

  /// Constructs a [SharedUser] instance.
  const SharedUser({required this.userId, this.firstName, this.lastName, this.username, this.photo});

  /// Creates a [SharedUser] instance from a JSON map.
  factory SharedUser.fromJson(Map<String, dynamic> json) => _$SharedUserFromJson(json);

  /// Converts a [SharedUser] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SharedUserToJson(this);
}
