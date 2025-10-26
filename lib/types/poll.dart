part of '../telegram_api.dart';

/// This object contains information about a poll.
@JsonSerializable()
class Poll {
  /// Unique poll identifier
  final String id;

  /// Poll question, 1-300 characters
  final String question;

  /// Optional. Special entities that appear in the question. Currently, only custom emoji entities are allowed in poll questions
  @JsonKey(name: 'question_entities')
  final List<MessageEntity>? questionEntities;

  /// List of poll options
  final List<PollOption> options;

  /// Total number of users that voted in the poll
  @JsonKey(name: 'total_voter_count')
  final int totalVoterCount;

  /// True, if the poll is closed
  @JsonKey(name: 'is_closed')
  final bool isClosed;

  /// True, if the poll is anonymous
  @JsonKey(name: 'is_anonymous')
  final bool isAnonymous;

  /// Poll type, currently can be "regular" or "quiz"
  final String type;

  /// True, if the poll allows multiple answers
  @JsonKey(name: 'allows_multiple_answers')
  final bool allowsMultipleAnswers;

  /// Optional. 0-based identifier of the correct answer option. Available only for polls in the quiz mode, which are closed, or was sent (not forwarded) by the bot or to the private chat with the bot.
  @JsonKey(name: 'correct_option_id')
  final int? correctOptionId;

  /// Optional. Text that is shown when a user chooses an incorrect answer or taps on the lamp icon in a quiz-style poll, 0-200 characters
  final String? explanation;

  /// Optional. Special entities like usernames, URLs, bot commands, etc. that appear in the explanation
  @JsonKey(name: 'explanation_entities')
  final List<MessageEntity>? explanationEntities;

  /// Optional. Amount of time in seconds the poll will be active after creation
  @JsonKey(name: 'open_period')
  final int? openPeriod;

  /// Optional. Point in time (Unix timestamp) when the poll will be automatically closed
  @JsonKey(name: 'close_date')
  final int? closeDate;

  /// Constructs a [Poll] instance.
  const Poll({
    required this.id,
    required this.question,
    required this.options,
    required this.totalVoterCount,
    required this.isClosed,
    required this.isAnonymous,
    required this.allowsMultipleAnswers,
    required this.type,
    this.questionEntities,
    this.correctOptionId,
    this.explanation,
    this.explanationEntities,
    this.openPeriod,
    this.closeDate,
  });

  /// Creates a [Poll] instance from a JSON map.
  factory Poll.fromJson(Map<String, dynamic> json) => _$PollFromJson(json);

  /// Converts a [Poll] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PollToJson(this);
}
