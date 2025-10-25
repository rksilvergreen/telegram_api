part of '../telegram_api.dart';

/// Use this method to remove webhook integration if you decide to switch back to getUpdates. Returns True on success.
@JsonSerializable()
class DeleteWebhook {
  /// Pass True to drop all pending updates
  @JsonKey(name: 'drop_pending_updates')
  final bool? dropPendingUpdates;

  /// Constructs a [DeleteWebhook] instance.
  const DeleteWebhook({this.dropPendingUpdates});

  /// Creates a [DeleteWebhook] instance from a JSON map.
  factory DeleteWebhook.fromJson(Map<String, dynamic> json) => _$DeleteWebhookFromJson(json);

  /// Converts a [DeleteWebhook] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteWebhookToJson(this);
}
