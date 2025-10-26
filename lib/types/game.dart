part of '../telegram_api.dart';

/// This object represents a game. Use BotFather to create and edit games, their short names will act as unique identifiers.
@JsonSerializable()
class Game {
  /// Title of the game
  final String title;

  /// Description of the game
  final String description;

  /// Photo that will be displayed in the game message in chats.
  final List<Map<String, dynamic>> photo;

  /// Optional. Brief description of the game or high scores included in the game message. Can be automatically edited to include current high scores for the game when the bot calls setGameScore, or manually edited using editMessageText. 0-4096 characters.
  final String? text;

  /// Optional. Special entities that appear in text, such as usernames, URLs, bot commands, etc.
  @JsonKey(name: 'text_entities')
  final List<MessageEntity>? textEntities;

  /// Optional. Animation that will be displayed in the game message in chats. Upload via BotFather
  final Animation? animation;

  /// Constructs a [Game] instance.
  const Game({
    required this.title,
    required this.description,
    required this.photo,
    this.text,
    this.textEntities,
    this.animation,
  });

  /// Creates a [Game] instance from a JSON map.
  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);

  /// Converts a [Game] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GameToJson(this);
}
