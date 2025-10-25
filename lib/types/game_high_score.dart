part of '../telegram_api.dart';

/// This object represents one row of the high scores table for a game.
@JsonSerializable()
class GameHighScore {
  /// Position in high score table for the game
  final int position;

  /// User
  final User user;

  /// Score
  final int score;

  /// Constructs a [GameHighScore] instance.
  const GameHighScore({required this.position, required this.user, required this.score});

  /// Creates a [GameHighScore] instance from a JSON map.
  factory GameHighScore.fromJson(Map<String, dynamic> json) => _$GameHighScoreFromJson(json);

  /// Converts a [GameHighScore] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GameHighScoreToJson(this);
}
