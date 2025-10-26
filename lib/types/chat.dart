part of '../telegram_api.dart';

/// This object represents a chat.
@JsonSerializable()
class Chat {
  /// Unique identifier for this chat. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a signed 64-bit integer or double-precision float type are safe for storing this identifier.
  final int id;

  /// Type of the chat, can be either "private", "group", "supergroup" or "channel"
  final String type;

  /// Optional. Title, for supergroups, channels and group chats
  final String? title;

  /// Optional. Username, for private chats, supergroups and channels if available
  final String? username;

  /// Optional. First name of the other party in a private chat
  @JsonKey(name: 'first_name')
  final String? firstName;

  /// Optional. Last name of the other party in a private chat
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Optional. True, if the supergroup chat is a forum (has topics enabled)
  @JsonKey(name: 'is_forum')
  final bool? isForum;

  /// Optional. True, if the chat is the direct messages chat of a channel
  @JsonKey(name: 'is_direct_messages')
  final bool? isDirectMessages;

  /// Constructs a [Chat] instance.
  const Chat({
    required this.id,
    required this.type,
    this.title,
    this.username,
    this.firstName,
    this.lastName,
    this.isForum,
    this.isDirectMessages,
  });

  /// Creates a [Chat] instance from a JSON map.
  factory Chat.fromJson(Map<String, dynamic> json) => _$ChatFromJson(json);

  /// Converts a [Chat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatToJson(this);
}
