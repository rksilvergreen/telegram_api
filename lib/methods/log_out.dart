part of '../telegram_api.dart';

/// Use this method to log out from the cloud Bot API server before launching the bot locally. You must log out the bot before running it locally, otherwise there is no guarantee that the bot will receive updates. After a successful call, you can immediately log in on a local server, but will not be able to log in back to the cloud Bot API server for 10 minutes. Returns True on success. Requires no parameters.
@JsonSerializable()
class LogOut {
  /// Constructs a [LogOut] instance.
  const LogOut();

  /// Creates a [LogOut] instance from a JSON map.
  factory LogOut.fromJson(Map<String, dynamic> json) => _$LogOutFromJson(json);

  /// Converts a [LogOut] instance to a JSON map.
  Map<String, dynamic> toJson() => _$LogOutToJson(this);
}
