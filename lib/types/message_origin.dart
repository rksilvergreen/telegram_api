part of '../telegram_api.dart';

/// This object describes the origin of a message. It can be one of - MessageOriginUser - MessageOriginHiddenUser - MessageOriginChat - MessageOriginChannel
@JsonSerializable()
class MessageOrigin {
  /// Constructs a [MessageOrigin] instance.
  const MessageOrigin();

  /// Creates a [MessageOrigin] instance from a JSON map.
  factory MessageOrigin.fromJson(Map<String, dynamic> json) => _$MessageOriginFromJson(json);

  /// Converts a [MessageOrigin] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageOriginToJson(this);
}
