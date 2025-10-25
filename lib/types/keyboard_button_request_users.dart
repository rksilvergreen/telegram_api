part of '../telegram_api.dart';

/// This object defines the criteria used to request suitable users. Information about the selected users will be shared with the bot when the corresponding button is pressed. More about requesting users: https://core.telegram.org/bots/features#chat-and-user-selection
@JsonSerializable()
class KeyboardButtonRequestUsers {
  /// Signed 32-bit identifier of the request that will be received back in the UsersShared object. Must be unique within the message
  @JsonKey(name: 'request_id')
  final int requestId;

  /// Optional. Pass True to request bots, pass False to request regular users. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'user_is_bot')
  final bool? userIsBot;

  /// Optional. Pass True to request premium users, pass False to request non-premium users. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'user_is_premium')
  final bool? userIsPremium;

  /// Optional. The maximum number of users to be selected; 1-10. Defaults to 1.
  @JsonKey(name: 'max_quantity')
  final int? maxQuantity;

  /// Optional. Pass True to request the users' first and last names
  @JsonKey(name: 'request_name')
  final bool? requestName;

  /// Optional. Pass True to request the users' usernames
  @JsonKey(name: 'request_username')
  final bool? requestUsername;

  /// Optional. Pass True to request the users' photos
  @JsonKey(name: 'request_photo')
  final bool? requestPhoto;

  /// Constructs a [KeyboardButtonRequestUsers] instance.
  const KeyboardButtonRequestUsers({
    required this.requestId,
    this.userIsBot,
    this.userIsPremium,
    this.maxQuantity,
    this.requestName,
    this.requestUsername,
    this.requestPhoto,
  });

  /// Creates a [KeyboardButtonRequestUsers] instance from a JSON map.
  factory KeyboardButtonRequestUsers.fromJson(Map<String, dynamic> json) => _$KeyboardButtonRequestUsersFromJson(json);

  /// Converts a [KeyboardButtonRequestUsers] instance to a JSON map.
  Map<String, dynamic> toJson() => _$KeyboardButtonRequestUsersToJson(this);
}
