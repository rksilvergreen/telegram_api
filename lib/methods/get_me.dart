part of '../telegram_api.dart';

/// A simple method for testing your bot's authentication token. Requires no parameters. Returns basic information about the bot in form of a User object.
@JsonSerializable()
class GetMe {
  /// Constructs a [GetMe] instance.
  const GetMe();

  /// Creates a [GetMe] instance from a JSON map.
  factory GetMe.fromJson(Map<String, dynamic> json) => _$GetMeFromJson(json);

  /// Converts a [GetMe] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetMeToJson(this);
}
