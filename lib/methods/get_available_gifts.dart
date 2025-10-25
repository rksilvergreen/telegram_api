part of '../telegram_api.dart';

/// Returns the list of gifts that can be sent by the bot to users and channel chats. Requires no parameters. Returns a Gifts object.
@JsonSerializable()
class GetAvailableGifts {
  /// Constructs a [GetAvailableGifts] instance.
  const GetAvailableGifts();

  /// Creates a [GetAvailableGifts] instance from a JSON map.
  factory GetAvailableGifts.fromJson(Map<String, dynamic> json) => _$GetAvailableGiftsFromJson(json);

  /// Converts a [GetAvailableGifts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetAvailableGiftsToJson(this);
}
