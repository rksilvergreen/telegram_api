part of '../telegram_api.dart';

/// This object describes the origin of a message. It can be one of - MessageOriginUser - MessageOriginHiddenUser - MessageOriginChat - MessageOriginChannel
abstract class MessageOrigin {
  /// Constructs a [MessageOrigin] instance.
  const MessageOrigin();

  /// Creates a [MessageOrigin] instance from a JSON map.
  factory MessageOrigin.fromJson(Map<String, dynamic> json) {
    switch (json['type'] as String) {
      case 'user':
        return MessageOriginUser.fromJson(json);
      case 'hidden_user':
        return MessageOriginHiddenUser.fromJson(json);
      case 'chat':
        return MessageOriginChat.fromJson(json);
      case 'channel':
        return MessageOriginChannel.fromJson(json);
      default:
        throw ArgumentError('Unknown MessageOrigin type: ${json['type']}');
    }
  }

  /// Converts a [MessageOrigin] instance to a JSON map.
  Map<String, dynamic> toJson();
}
