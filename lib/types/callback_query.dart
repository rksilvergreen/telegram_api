part of '../telegram_api.dart';

/// This object represents an incoming callback query from a callback button in an inline keyboard. If the button that originated the query was attached to a message sent by the bot, the field message will be present. If the button was attached to a message sent via the bot (in inline mode), the field inline_message_id will be present. Exactly one of the fields data or game_short_name will be present.
@JsonSerializable()
class CallbackQuery {
  /// Unique identifier for this query
  final String id;

  /// Sender
  final User from;

  /// Optional. Message sent by the bot with the callback button that originated the query
  final MaybeInaccessibleMessage? message;

  /// Optional. Identifier of the message sent via the bot in inline mode, that originated the query.
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// Global identifier, uniquely corresponding to the chat to which the message with the callback button was sent. Useful for high scores in games.
  @JsonKey(name: 'chat_instance')
  final String chatInstance;

  /// Optional. Data associated with the callback button. Be aware that the message originated the query can contain no callback buttons with this data.
  final String? data;

  /// Optional. Short name of a Game to be returned, serves as the unique identifier for the game
  @JsonKey(name: 'game_short_name')
  final String? gameShortName;

  /// Constructs a [CallbackQuery] instance.
  const CallbackQuery({
    required this.id,
    required this.from,
    required this.chatInstance,
    this.message,
    this.inlineMessageId,
    this.data,
    this.gameShortName,
  });

  /// Creates a [CallbackQuery] instance from a JSON map.
  factory CallbackQuery.fromJson(Map<String, dynamic> json) => _$CallbackQueryFromJson(json);

  /// Converts a [CallbackQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CallbackQueryToJson(this);
}
