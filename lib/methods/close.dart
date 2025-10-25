part of '../telegram_api.dart';

/// Use this method to close the bot instance before moving it from one local server to another. You need to delete the webhook before calling this method to ensure that the bot isn't launched again after server restart. The method will return error 429 in the first 10 minutes after the bot is launched. Returns True on success. Requires no parameters.
@JsonSerializable()
class Close {
  /// Constructs a [Close] instance.
  const Close();

  /// Creates a [Close] instance from a JSON map.
  factory Close.fromJson(Map<String, dynamic> json) => _$CloseFromJson(json);

  /// Converts a [Close] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CloseToJson(this);
}
