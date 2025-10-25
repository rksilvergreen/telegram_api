part of '../telegram_api.dart';

/// Use this method to get custom emoji stickers, which can be used as a forum topic icon by any user. Requires no parameters. Returns an Array of Sticker objects.
@JsonSerializable()
class GetForumTopicIconStickers {
  /// Constructs a [GetForumTopicIconStickers] instance.
  const GetForumTopicIconStickers();

  /// Creates a [GetForumTopicIconStickers] instance from a JSON map.
  factory GetForumTopicIconStickers.fromJson(Map<String, dynamic> json) => _$GetForumTopicIconStickersFromJson(json);

  /// Converts a [GetForumTopicIconStickers] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetForumTopicIconStickersToJson(this);
}
