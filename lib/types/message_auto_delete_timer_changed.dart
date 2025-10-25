part of '../telegram_api.dart';

/// This object represents a service message about a change in auto-delete timer settings.
@JsonSerializable()
class MessageAutoDeleteTimerChanged {
  /// New auto-delete time for messages in the chat; in seconds
  @JsonKey(name: 'message_auto_delete_time')
  final int messageAutoDeleteTime;

  /// Constructs a [MessageAutoDeleteTimerChanged] instance.
  const MessageAutoDeleteTimerChanged({required this.messageAutoDeleteTime});

  /// Creates a [MessageAutoDeleteTimerChanged] instance from a JSON map.
  factory MessageAutoDeleteTimerChanged.fromJson(Map<String, dynamic> json) =>
      _$MessageAutoDeleteTimerChangedFromJson(json);

  /// Converts a [MessageAutoDeleteTimerChanged] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageAutoDeleteTimerChangedToJson(this);
}
