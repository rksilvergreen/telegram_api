part of '../telegram_api.dart';

/// This object represents one result of an inline query. Telegram clients currently support results of the following 20 types: - InlineQueryResultCachedAudio - InlineQueryResultCachedDocument - InlineQueryResultCachedGif - InlineQueryResultCachedMpeg4Gif - InlineQueryResultCachedPhoto - InlineQueryResultCachedSticker - InlineQueryResultCachedVideo - InlineQueryResultCachedVoice - InlineQueryResultArticle - InlineQueryResultAudio - InlineQueryResultContact - InlineQueryResultGame - InlineQueryResultDocument - InlineQueryResultGif - InlineQueryResultLocation - InlineQueryResultMpeg4Gif - InlineQueryResultPhoto - InlineQueryResultVenue - InlineQueryResultVideo - InlineQueryResultVoice Note: All URLs passed in inline query results will be available to end users and therefore must be assumed to be public.
@JsonSerializable()
class InlineQueryResult {
  /// Constructs a [InlineQueryResult] instance.
  const InlineQueryResult();

  /// Creates a [InlineQueryResult] instance from a JSON map.
  factory InlineQueryResult.fromJson(Map<String, dynamic> json) => _$InlineQueryResultFromJson(json);

  /// Converts a [InlineQueryResult] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InlineQueryResultToJson(this);
}
