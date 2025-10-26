part of '../telegram_api.dart';

/// The message was originally sent by a known user.
@JsonSerializable()
class MessageOriginUser extends MessageOrigin {
  /// Type of the message origin, always "user"
  final String type;

  /// Date the message was sent originally in Unix time
  final int date;

  /// User that sent the message originally
  @JsonKey(name: 'sender_user')
  final User senderUser;

  /// Constructs a [MessageOriginUser] instance.
  const MessageOriginUser({required this.date, required this.senderUser}) : type = 'user';

  /// Creates a [MessageOriginUser] instance from a JSON map.
  factory MessageOriginUser.fromJson(Map<String, dynamic> json) => _$MessageOriginUserFromJson(json);

  /// Converts a [MessageOriginUser] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$MessageOriginUserToJson(this);
}
