part of '../telegram_api.dart';

/// Represents a location to which a chat is connected.
@JsonSerializable()
class ChatLocation {
  /// The location to which the supergroup is connected. Can't be a live location.
  final Location location;

  /// Location address; 1-64 characters, as defined by the chat owner
  final String address;

  /// Constructs a [ChatLocation] instance.
  const ChatLocation({required this.location, required this.address});

  /// Creates a [ChatLocation] instance from a JSON map.
  factory ChatLocation.fromJson(Map<String, dynamic> json) => _$ChatLocationFromJson(json);

  /// Converts a [ChatLocation] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChatLocationToJson(this);
}
