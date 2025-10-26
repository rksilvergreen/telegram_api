part of '../telegram_api.dart';

/// Describes the connection of the bot with a business account.
@JsonSerializable()
class BusinessConnection {
  /// Unique identifier of the business connection
  final String id;

  /// Business account user that created the business connection
  final User user;

  /// Identifier of a private chat with the user who created the business connection. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier.
  @JsonKey(name: 'user_chat_id')
  final int userChatId;

  /// Date the connection was established in Unix time
  final int date;

  /// Optional. Rights of the business bot
  final BusinessBotRights? rights;

  /// True, if the connection is active
  @JsonKey(name: 'is_enabled')
  final bool isEnabled;

  /// Constructs a [BusinessConnection] instance.
  const BusinessConnection({
    required this.id,
    required this.user,
    required this.userChatId,
    required this.date,
    required this.isEnabled,
    this.rights,
  });

  /// Creates a [BusinessConnection] instance from a JSON map.
  factory BusinessConnection.fromJson(Map<String, dynamic> json) => _$BusinessConnectionFromJson(json);

  /// Converts a [BusinessConnection] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessConnectionToJson(this);
}
