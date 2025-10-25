part of '../telegram_api.dart';

/// Use this method to stop updating a live location message before live_period expires. On success, if the message is not an inline message, the edited Message is returned, otherwise True is returned.
@JsonSerializable()
class StopMessageLiveLocation {
  /// Unique identifier of the business connection on behalf of which the message to be edited was sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Required if inline_message_id is not specified. Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Required if inline_message_id is not specified. Identifier of the message with live location to stop
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Required if chat_id and message_id are not specified. Identifier of the inline message
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// A JSON-serialized object for a new inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [StopMessageLiveLocation] instance.
  const StopMessageLiveLocation({
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.replyMarkup,
  });

  /// Creates a [StopMessageLiveLocation] instance from a JSON map.
  factory StopMessageLiveLocation.fromJson(Map<String, dynamic> json) => _$StopMessageLiveLocationFromJson(json);

  /// Converts a [StopMessageLiveLocation] instance to a JSON map.
  Map<String, dynamic> toJson() => _$StopMessageLiveLocationToJson(this);
}
