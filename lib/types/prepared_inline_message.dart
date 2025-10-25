part of '../telegram_api.dart';

/// Describes an inline message to be sent by a user of a Mini App.
@JsonSerializable()
class PreparedInlineMessage {
  /// Unique identifier of the prepared message
  final String id;

  /// Expiration date of the prepared message, in Unix time. Expired prepared messages can no longer be used
  @JsonKey(name: 'expiration_date')
  final int expirationDate;

  /// Constructs a [PreparedInlineMessage] instance.
  const PreparedInlineMessage({required this.id, required this.expirationDate});

  /// Creates a [PreparedInlineMessage] instance from a JSON map.
  factory PreparedInlineMessage.fromJson(Map<String, dynamic> json) => _$PreparedInlineMessageFromJson(json);

  /// Converts a [PreparedInlineMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PreparedInlineMessageToJson(this);
}
