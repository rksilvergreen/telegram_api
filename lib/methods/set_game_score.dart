part of '../telegram_api.dart';

/// Use this method to set the score of the specified user in a game message. On success, if the message is not an inline message, the Message is returned, otherwise True is returned. Returns an error, if the new score is not greater than the user's current score in the chat and force is False.
@JsonSerializable()
class SetGameScore {
  /// User identifier
  @JsonKey(name: 'user_id')
  final int userId;

  /// New score, must be non-negative
  final int score;

  /// Pass True if the high score is allowed to decrease. This can be useful when fixing mistakes or banning cheaters
  final bool? force;

  /// Pass True if the game message should not be automatically edited to include the current scoreboard
  @JsonKey(name: 'disable_edit_message')
  final bool? disableEditMessage;

  /// Required if inline_message_id is not specified. Unique identifier for the target chat
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Required if inline_message_id is not specified. Identifier of the sent message
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Required if chat_id and message_id are not specified. Identifier of the inline message
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// Constructs a [SetGameScore] instance.
  const SetGameScore({
    required this.userId,
    required this.score,
    this.force,
    this.disableEditMessage,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
  });

  /// Creates a [SetGameScore] instance from a JSON map.
  factory SetGameScore.fromJson(Map<String, dynamic> json) => _$SetGameScoreFromJson(json);

  /// Converts a [SetGameScore] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetGameScoreToJson(this);
}
