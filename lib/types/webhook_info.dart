part of '../telegram_api.dart';

/// Describes the current status of a webhook.
@JsonSerializable()
class WebhookInfo {
  /// Webhook URL, may be empty if webhook is not set up
  final String url;

  /// True, if a custom certificate was provided for webhook certificate checks
  @JsonKey(name: 'has_custom_certificate')
  final bool hasCustomCertificate;

  /// Number of updates awaiting delivery
  @JsonKey(name: 'pending_update_count')
  final int pendingUpdateCount;

  /// Optional. Currently used webhook IP address
  @JsonKey(name: 'ip_address')
  final String? ipAddress;

  /// Optional. Unix time for the most recent error that happened when trying to deliver an update via webhook
  @JsonKey(name: 'last_error_date')
  final int? lastErrorDate;

  /// Optional. Error message in human-readable format for the most recent error that happened when trying to deliver an update via webhook
  @JsonKey(name: 'last_error_message')
  final String? lastErrorMessage;

  /// Optional. Unix time of the most recent error that happened when trying to synchronize available updates with Telegram datacenters
  @JsonKey(name: 'last_synchronization_error_date')
  final int? lastSynchronizationErrorDate;

  /// Optional. The maximum allowed number of simultaneous HTTPS connections to the webhook for update delivery
  @JsonKey(name: 'max_connections')
  final int? maxConnections;

  /// Optional. A list of update types the bot is subscribed to. Defaults to all update types except chat_member
  @JsonKey(name: 'allowed_updates')
  final List<String>? allowedUpdates;

  /// Constructs a [WebhookInfo] instance.
  const WebhookInfo({
    required this.url,
    required this.hasCustomCertificate,
    required this.pendingUpdateCount,
    this.ipAddress,
    this.lastErrorDate,
    this.lastErrorMessage,
    this.lastSynchronizationErrorDate,
    this.maxConnections,
    this.allowedUpdates,
  });

  /// Creates a [WebhookInfo] instance from a JSON map.
  factory WebhookInfo.fromJson(Map<String, dynamic> json) => _$WebhookInfoFromJson(json);

  /// Converts a [WebhookInfo] instance to a JSON map.
  Map<String, dynamic> toJson() => _$WebhookInfoToJson(this);
}
