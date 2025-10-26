part of '../telegram_api.dart';

/// This object contains information about a chat that was shared with the bot using a KeyboardButtonRequestChat button.
@JsonSerializable()
class ChatShared {
  /// Identifier of the request
  @JsonKey(name: 'request_id')
  final int requestId;

  /// Identifier of the shared chat. This number may have more than 32 significant bits and some programming languages may have difficulty/silent defects in interpreting it. But it has at most 52 significant bits, so a 64-bit integer or double-precision float type are safe for storing this identifier. The bot may not have access to the chat and could be unable to use this identifier, unless the chat is already known to the bot by some other means.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Optional. Title of the chat, if the title was requested by the bot.
  final String? title;

  /// Optional. Username of the chat, if the username was requested by the bot and available.
  final String? username;

  /// Optional. Available sizes of the chat photo, if the photo was requested by the bot
  final List<PhotoSize>? photo;

  /// Constructs a [ChatShared] instance.
  const ChatShared({required this.requestId, required this.chatId, this.title, this.username, this.photo});

  /// Creates a [ChatShared] instance from a JSON map.
  factory ChatShared.fromJson(Map<String, dynamic> json) => _$ChatSharedFromJson(json);

  /// Converts a [ChatShared] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatSharedToJson(this);
}
