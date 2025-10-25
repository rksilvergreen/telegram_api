part of '../telegram_api.dart';

/// This object represents the content of a service message, sent whenever a user in the chat triggers a proximity alert set by another user.
@JsonSerializable()
class ProximityAlertTriggered {
  /// User that triggered the alert
  final User traveler;

  /// User that set the alert
  final User watcher;

  /// The distance between the users
  final int distance;

  /// Constructs a [ProximityAlertTriggered] instance.
  const ProximityAlertTriggered({required this.traveler, required this.watcher, required this.distance});

  /// Creates a [ProximityAlertTriggered] instance from a JSON map.
  factory ProximityAlertTriggered.fromJson(Map<String, dynamic> json) => _$ProximityAlertTriggeredFromJson(json);

  /// Converts a [ProximityAlertTriggered] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ProximityAlertTriggeredToJson(this);
}
