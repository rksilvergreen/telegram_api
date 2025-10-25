part of '../telegram_api.dart';

/// The message was originally sent by an unknown user.
@JsonSerializable()
class MessageOriginHiddenUser {
  /// Type of the message origin, always "hidden_user"
  final String type;

  /// Date the message was sent originally in Unix time
  final int date;

  /// Name of the user that sent the message originally
  @JsonKey(name: 'sender_user_name')
  final String senderUserName;

  /// Constructs a [MessageOriginHiddenUser] instance.
  const MessageOriginHiddenUser({required this.type, required this.date, required this.senderUserName});

  /// Creates a [MessageOriginHiddenUser] instance from a JSON map.
  factory MessageOriginHiddenUser.fromJson(Map<String, dynamic> json) => _$MessageOriginHiddenUserFromJson(json);

  /// Converts a [MessageOriginHiddenUser] instance to a JSON map.
  Map<String, dynamic> toJson() => _$MessageOriginHiddenUserToJson(this);
}
