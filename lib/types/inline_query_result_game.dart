part of '../telegram_api.dart';

/// Represents a Game.
@JsonSerializable()
class InlineQueryResultGame extends InlineQueryResult {
  /// Type of the result, must be game
  final String type;

  /// Unique identifier for this result, 1-64 bytes
  final String id;

  /// Short name of the game
  @JsonKey(name: 'game_short_name')
  final String gameShortName;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [InlineQueryResultGame] instance.
  const InlineQueryResultGame({ required this.id, required this.gameShortName, this.replyMarkup}) : type = 'game';

  /// Creates a [InlineQueryResultGame] instance from a JSON map.
  factory InlineQueryResultGame.fromJson(Map<String, dynamic> json) => _$InlineQueryResultGameFromJson(json);

  /// Converts a [InlineQueryResultGame] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultGameToJson(this);
}
