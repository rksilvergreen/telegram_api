part of '../telegram_api.dart';

/// This object describes a message that can be inaccessible to the bot. It can be one of - Message - InaccessibleMessage
abstract class MaybeInaccessibleMessage {
  /// Constructs a [MaybeInaccessibleMessage] instance.
  const MaybeInaccessibleMessage();

  /// Creates a [MaybeInaccessibleMessage] instance from a JSON map.
  factory MaybeInaccessibleMessage.fromJson(Map<String, dynamic> json) {
    switch (json['date'] as int) {
      case 0:
        return InaccessibleMessage.fromJson(json);
      default:
        return Message.fromJson(json);
    }
  }

  /// Converts a [MaybeInaccessibleMessage] instance to a JSON map.
  Map<String, dynamic> toJson();
}
