part of '../telegram_api.dart';

/// This object represents a Telegram user or bot.
@JsonSerializable()
class User {
  /// Unique identifier for this user or bot. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
  final int id;

  /// True, if this user is a bot
  @JsonKey(name: 'is_bot')
  final bool isBot;

  /// User's or bot's first name
  @JsonKey(name: 'first_name')
  final String firstName;

  /// Optional. User's or bot's last name
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. User's or bot's username
  final String? username;

  /// Optional. IETF language tag of the user's language
  @JsonKey(name: 'language_code')
  final String? languageCode;

  /// Optional. True, if this user is a Telegram Premium user
  @JsonKey(name: 'is_premium')
  final bool? isPremium;

  /// Optional. True, if this user added the bot to the attachment menu
  @JsonKey(name: 'added_to_attachment_menu')
  final bool? addedToAttachmentMenu;

  /// Optional. True, if the bot can be invited to groups. Returned only in getMe.
  @JsonKey(name: 'can_join_groups')
  final bool? canJoinGroups;

  /// Optional. True, if privacy mode is disabled for the bot. Returned only in getMe.
  @JsonKey(name: 'can_read_all_group_messages')
  final bool? canReadAllGroupMessages;

  /// Optional. True, if the bot supports inline queries. Returned only in getMe.
  @JsonKey(name: 'supports_inline_queries')
  final bool? supportsInlineQueries;

  /// Optional. True, if the bot can be connected to a Telegram Business account to receive its messages. Returned only in getMe.
  @JsonKey(name: 'can_connect_to_business')
  final bool? canConnectToBusiness;

  /// Optional. True, if the bot has a main Web App. Returned only in getMe.
  @JsonKey(name: 'has_main_web_app')
  final bool? hasMainWebApp;

  /// Constructs a [User] instance.
  const User({
    required this.id,
    required this.isBot,
    required this.firstName,
    this.lastName,
    this.username,
    this.languageCode,
    this.isPremium,
    this.addedToAttachmentMenu,
    this.canJoinGroups,
    this.canReadAllGroupMessages,
    this.supportsInlineQueries,
    this.canConnectToBusiness,
    this.hasMainWebApp,
  });

  /// Creates a [User] instance from a JSON map.
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Converts a [User] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
