part of '../telegram_api.dart';

/// Use this method to set the result of an interaction with a Web App and send a corresponding message on behalf of the user to the chat from which the query originated. On success, a SentWebAppMessage object is returned.
@JsonSerializable()
class AnswerWebAppQuery {
  /// Unique identifier for the query to be answered
  @JsonKey(name: 'web_app_query_id')
  final String webAppQueryId;

  /// A JSON-serialized object describing the message to be sent
  @InlineQueryResultConverter()
  final InlineQueryResult result;

  /// Constructs a [AnswerWebAppQuery] instance.
  const AnswerWebAppQuery({required this.webAppQueryId, required this.result});

  /// Creates a [AnswerWebAppQuery] instance from a JSON map.
  factory AnswerWebAppQuery.fromJson(Map<String, dynamic> json) => _$AnswerWebAppQueryFromJson(json);

  /// Converts a [AnswerWebAppQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AnswerWebAppQueryToJson(this);
}
