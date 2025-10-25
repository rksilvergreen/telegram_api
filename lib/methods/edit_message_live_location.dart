part of '../telegram_api.dart';

/// Use this method to edit live location messages. A location can be edited until its live_period expires or editing is explicitly disabled by a call to stopMessageLiveLocation. On success, if the edited message is not an inline message, the edited Message is returned, otherwise True is returned.
@JsonSerializable()
class EditMessageLiveLocation {
  /// Unique identifier of the business connection on behalf of which the message to be edited was sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Required if inline_message_id is not specified. Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Required if inline_message_id is not specified. Identifier of the message to edit
  @JsonKey(name: 'message_id')
  final int? messageId;

  /// Required if chat_id and message_id are not specified. Identifier of the inline message
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// Latitude of new location
  final double latitude;

  /// Longitude of new location
  final double longitude;

  /// New period in seconds during which the location can be updated, starting from the message send date. If 0x7FFFFFFF is specified, then the location can be updated forever. Otherwise, the new value must not exceed the current live_period by more than a day, and the live location expiration date must remain within the next 90 days. If not specified, then live_period remains unchanged
  @JsonKey(name: 'live_period')
  final int? livePeriod;

  /// The radius of uncertainty for the location, measured in meters; 0-1500
  @JsonKey(name: 'horizontal_accuracy')
  final double? horizontalAccuracy;

  /// Direction in which the user is moving, in degrees. Must be between 1 and 360 if specified.
  final int? heading;

  /// The maximum distance for proximity alerts about approaching another chat member, in meters. Must be between 1 and 100000 if specified.
  @JsonKey(name: 'proximity_alert_radius')
  final int? proximityAlertRadius;

  /// A JSON-serialized object for a new inline keyboard.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageLiveLocation] instance.
  const EditMessageLiveLocation({
    required this.latitude,
    required this.longitude,
    this.businessConnectionId,
    this.chatId,
    this.messageId,
    this.inlineMessageId,
    this.livePeriod,
    this.horizontalAccuracy,
    this.heading,
    this.proximityAlertRadius,
    this.replyMarkup,
  });

  /// Creates a [EditMessageLiveLocation] instance from a JSON map.
  factory EditMessageLiveLocation.fromJson(Map<String, dynamic> json) => _$EditMessageLiveLocationFromJson(json);

  /// Converts a [EditMessageLiveLocation] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageLiveLocationToJson(this);
}
