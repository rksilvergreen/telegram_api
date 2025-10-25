part of '../telegram_api.dart';

/// Use this method to send a native poll. On success, the sent Message is returned.
@JsonSerializable()
class SendPoll {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername). Polls can't be sent to channel direct messages chats.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Poll question, 1-300 characters
  final String question;

  /// Mode for parsing entities in the question. See formatting options for more details. Currently, only custom emoji entities are allowed
  @JsonKey(name: 'question_parse_mode')
  final String? questionParseMode;

  /// A JSON-serialized list of special entities that appear in the poll question. It can be specified instead of question_parse_mode
  @JsonKey(name: 'question_entities')
  final List<MessageEntity>? questionEntities;

  /// A JSON-serialized list of 2-12 answer options
  final List<InputPollOption> options;

  /// True, if the poll needs to be anonymous, defaults to True
  @JsonKey(name: 'is_anonymous')
  final bool? isAnonymous;

  /// Poll type, "quiz" or "regular", defaults to "regular"
  final String? type;

  /// True, if the poll allows multiple answers, ignored for polls in quiz mode, defaults to False
  @JsonKey(name: 'allows_multiple_answers')
  final bool? allowsMultipleAnswers;

  /// 0-based identifier of the correct answer option, required for polls in quiz mode
  @JsonKey(name: 'correct_option_id')
  final int? correctOptionId;

  /// Text that is shown when a user chooses an incorrect answer or taps on the lamp icon in a quiz-style poll, 0-200 characters with at most 2 line feeds after entities parsing
  final String? explanation;

  /// Mode for parsing entities in the explanation. See formatting options for more details.
  @JsonKey(name: 'explanation_parse_mode')
  final String? explanationParseMode;

  /// A JSON-serialized list of special entities that appear in the poll explanation. It can be specified instead of explanation_parse_mode
  @JsonKey(name: 'explanation_entities')
  final List<MessageEntity>? explanationEntities;

  /// Amount of time in seconds the poll will be active after creation, 5-600. Can't be used together with close_date.
  @JsonKey(name: 'open_period')
  final int? openPeriod;

  /// Point in time (Unix timestamp) when the poll will be automatically closed. Must be at least 5 and no more than 600 seconds in the future. Can't be used together with open_period.
  @JsonKey(name: 'close_date')
  final int? closeDate;

  /// Pass True if the poll needs to be immediately closed. This can be useful for poll preview.
  @JsonKey(name: 'is_closed')
  final bool? isClosed;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// Additional interface options. A JSON-serialized object for an inline keyboard, custom reply keyboard, instructions to remove a reply keyboard or to force a reply from the user
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendPoll] instance.
  const SendPoll({
    required this.chatId,
    required this.question,
    required this.options,
    this.businessConnectionId,
    this.messageThreadId,
    this.questionParseMode,
    this.questionEntities,
    this.isAnonymous,
    this.type,
    this.allowsMultipleAnswers,
    this.correctOptionId,
    this.explanation,
    this.explanationParseMode,
    this.explanationEntities,
    this.openPeriod,
    this.closeDate,
    this.isClosed,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendPoll] instance from a JSON map.
  factory SendPoll.fromJson(Map<String, dynamic> json) => _$SendPollFromJson(json);

  /// Converts a [SendPoll] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendPollToJson(this);
}
