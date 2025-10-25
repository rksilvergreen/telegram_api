part of '../telegram_api.dart';

/// Use this method to get current webhook status. Requires no parameters. On success, returns a WebhookInfo object. If the bot is using getUpdates, will return an object with the url field empty.
@JsonSerializable()
class GetWebhookInfo {
  /// Constructs a [GetWebhookInfo] instance.
  const GetWebhookInfo();

  /// Creates a [GetWebhookInfo] instance from a JSON map.
  factory GetWebhookInfo.fromJson(Map<String, dynamic> json) => _$GetWebhookInfoFromJson(json);

  /// Converts a [GetWebhookInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetWebhookInfoToJson(this);
}
