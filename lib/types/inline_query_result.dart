part of '../telegram_api.dart';

/// This object represents one result of an inline query. Telegram clients currently support results of the following 20 types: - InlineQueryResultCachedAudio - InlineQueryResultCachedDocument - InlineQueryResultCachedGif - InlineQueryResultCachedMpeg4Gif - InlineQueryResultCachedPhoto - InlineQueryResultCachedSticker - InlineQueryResultCachedVideo - InlineQueryResultCachedVoice - InlineQueryResultArticle - InlineQueryResultAudio - InlineQueryResultContact - InlineQueryResultGame - InlineQueryResultDocument - InlineQueryResultGif - InlineQueryResultLocation - InlineQueryResultMpeg4Gif - InlineQueryResultPhoto - InlineQueryResultVenue - InlineQueryResultVideo - InlineQueryResultVoice Note: All URLs passed in inline query results will be available to end users and therefore must be assumed to be public.
 
 abstract class InlineQueryResult {
  /// Constructs a [InlineQueryResult] instance.
  const InlineQueryResult();

  /// Creates a [InlineQueryResult] instance from a JSON map.
  factory InlineQueryResult.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'article':
        return InlineQueryResultArticle.fromJson(json);
      case 'photo':
        return InlineQueryResultPhoto.fromJson(json);
      case 'gif':
        return InlineQueryResultGif.fromJson(json);
      case 'mpeg4_gif':
        return InlineQueryResultMpeg4Gif.fromJson(json);
      case 'video':
        return InlineQueryResultVideo.fromJson(json);
      case 'audio':
        return InlineQueryResultAudio.fromJson(json);
      case 'voice':
        return InlineQueryResultVoice.fromJson(json);
      case 'document':
        return InlineQueryResultDocument.fromJson(json);
      case 'location':
        return InlineQueryResultLocation.fromJson(json);
      case 'venue':
        return InlineQueryResultVenue.fromJson(json);
      case 'contact':
        return InlineQueryResultContact.fromJson(json);
      case 'game':
        return InlineQueryResultGame.fromJson(json);
      case 'cached_photo':
        return InlineQueryResultCachedPhoto.fromJson(json);
      case 'cached_gif':
        return InlineQueryResultCachedGif.fromJson(json);
      case 'cached_mpeg4_gif':
        return InlineQueryResultCachedMpeg4Gif.fromJson(json);
      case 'cached_sticker':
        return InlineQueryResultCachedSticker.fromJson(json);
      case 'cached_document':
        return InlineQueryResultCachedDocument.fromJson(json);
      case 'cached_video':
        return InlineQueryResultCachedVideo.fromJson(json);
      case 'cached_voice':
        return InlineQueryResultCachedVoice.fromJson(json);
      case 'cached_audio':
        return InlineQueryResultCachedAudio.fromJson(json);
      default:
        throw ArgumentError('Unknown InlineQueryResult type: ${json["type"]}');
    }
  }

  /// Converts a [InlineQueryResult] instance to a JSON map.
  Map<String, dynamic> toJson();
}
