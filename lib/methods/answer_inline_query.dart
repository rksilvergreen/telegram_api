part of '../telegram_api.dart';

/// Use this method to send answers to an inline query. On success, True is returned. No more than 50 results per query are allowed.
@JsonSerializable()
class AnswerInlineQuery {
  /// Unique identifier for the answered query
  @JsonKey(name: 'inline_query_id')
  final String inlineQueryId;

  /// A JSON-serialized array of results for the inline query
  final List<InlineQueryResult> results;

  /// The maximum amount of time in seconds that the result of the inline query may be cached on the server. Defaults to 300.
  @JsonKey(name: 'cache_time')
  final int? cacheTime;

  /// Pass True if results may be cached on the server side only for the user that sent the query. By default, results may be returned to any user who sends the same query.
  @JsonKey(name: 'is_personal')
  final bool? isPersonal;

  /// Pass the offset that a client should send in the next query with the same text to receive more results. Pass an empty string if there are no more results or if you don't support pagination. Offset length can't exceed 64 bytes.
  @JsonKey(name: 'next_offset')
  final String? nextOffset;

  /// A JSON-serialized object describing a button to be shown above inline query results
  final InlineQueryResultsButton? button;

  /// Constructs a [AnswerInlineQuery] instance.
  const AnswerInlineQuery({
    required this.inlineQueryId,
    required this.results,
    this.cacheTime,
    this.isPersonal,
    this.nextOffset,
    this.button,
  });

  /// Creates a [AnswerInlineQuery] instance from a JSON map.
  factory AnswerInlineQuery.fromJson(Map<String, dynamic> json) => _$AnswerInlineQueryFromJson(json);

  /// Converts a [AnswerInlineQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AnswerInlineQueryToJson(this);
}

List<InlineQueryResult> _inlineQueryResultsFromJson(dynamic json) {
  return (json as List).map((e) => InlineQueryResult.fromJson(e as Map<String, dynamic>)).toList();
}