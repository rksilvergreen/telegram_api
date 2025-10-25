part of '../telegram_api.dart';

/// Describes an inline message sent by a Web App on behalf of a user.
@JsonSerializable()
class SentWebAppMessage {
  /// Optional. Identifier of the sent inline message. Available only if there is an inline keyboard attached to the message.
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// Constructs a [SentWebAppMessage] instance.
  const SentWebAppMessage({this.inlineMessageId});

  /// Creates a [SentWebAppMessage] instance from a JSON map.
  factory SentWebAppMessage.fromJson(Map<String, dynamic> json) => _$SentWebAppMessageFromJson(json);

  /// Converts a [SentWebAppMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SentWebAppMessageToJson(this);
}
