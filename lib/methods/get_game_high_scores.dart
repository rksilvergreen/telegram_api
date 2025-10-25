part of '../telegram_api.dart';

/// Use this method to get data for high score tables. Will return the score of the specified user and several of their neighbors in a game. Returns an Array of GameHighScore objects.
@JsonSerializable()
class GetGameHighScores {
  /// Target user id
  @JsonKey(name: 'user_id')
  final int userId;

  /// Required if inline_message_id is not specified. Unique identifier for the target chat
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Required if inline_message_id is not specified. Identifier of the sent message
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Required if chat_id and message_id are not specified. Identifier of the inline message
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// Constructs a [GetGameHighScores] instance.
  const GetGameHighScores({required this.userId, this.chatId, this.messageId, this.inlineMessageId});

  /// Creates a [GetGameHighScores] instance from a JSON map.
  factory GetGameHighScores.fromJson(Map<String, dynamic> json) => _$GetGameHighScoresFromJson(json);

  /// Converts a [GetGameHighScores] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetGameHighScoresToJson(this);
}
