part of '../telegram_api.dart';

/// This object represents a unique message identifier.
@JsonSerializable()
class MessageId {
  /// Unique message identifier. In specific instances (e.g., message containing a video sent to a big chat), the server might automatically schedule a message instead of sending it immediately. In such cases, this field will be 0 and the relevant message will be unusable until it is actually sent
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Constructs a [MessageId] instance.
  const MessageId({required this.messageId});

  /// Creates a [MessageId] instance from a JSON map.
  factory MessageId.fromJson(Map<String, dynamic> json) => _$MessageIdFromJson(json);

  /// Converts a [MessageId] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageIdToJson(this);
}
