part of '../telegram_api.dart';

/// This object represents an incoming inline query. When the user sends an empty query, your bot could return some default or trending results.
@JsonSerializable()
class InlineQuery {
  /// Unique identifier for this query
  final String id;

  /// Sender
  final User from;

  /// Text of the query (up to 256 characters)
  final String query;

  /// Offset of the results to be returned, can be controlled by the bot
  final String offset;

  /// Optional. Type of the chat from which the inline query was sent. Can be either "sender" for a private chat with the inline query sender, "private", "group", "supergroup", or "channel". The chat type should be always known for requests sent from official clients and most third-party clients, unless the request was sent from a secret chat
  @JsonKey(name: 'chat_type')
  final String? chatType;

  /// Optional. Sender location, only for bots that request user location
  final Location? location;

  /// Constructs a [InlineQuery] instance.
  const InlineQuery({
    required this.id,
    required this.from,
    required this.query,
    required this.offset,
    this.chatType,
    this.location,
  });

  /// Creates a [InlineQuery] instance from a JSON map.
  factory InlineQuery.fromJson(Map<String, dynamic> json) => _$InlineQueryFromJson(json);

  /// Converts a [InlineQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InlineQueryToJson(this);
}
