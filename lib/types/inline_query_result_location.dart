part of '../telegram_api.dart';

/// Represents a location on a map. By default, the location will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the location.
@JsonSerializable()
class InlineQueryResultLocation extends InlineQueryResult {
  /// Type of the result, must be location
  final String type;

  /// Unique identifier for this result, 1-64 Bytes
  final String id;

  /// Location latitude in degrees
  final double latitude;

  /// Location longitude in degrees
  final double longitude;

  /// Location title
  final String title;

  /// Optional. The radius of uncertainty for the location, measured in meters; 0-1500
  @JsonKey(name: 'horizontal_accuracy')
  final double? horizontalAccuracy;

  /// Optional. Period in seconds during which the location can be updated, should be between 60 and 86400, or 0x7FFFFFFF for live locations that can be edited indefinitely.
  @JsonKey(name: 'live_period')
  final int? livePeriod;

  /// Optional. For live locations, a direction in which the user is moving, in degrees. Must be between 1 and 360 if specified.
  final int? heading;

  /// Optional. For live locations, a maximum distance for proximity alerts about approaching another chat member, in meters. Must be between 1 and 100000 if specified.
  @JsonKey(name: 'proximity_alert_radius')
  final int? proximityAlertRadius;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the location
  @JsonKey(name: 'input_message_content')
  final InputMessageContent? inputMessageContent;

  /// Optional. Url of the thumbnail for the result
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;

  /// Optional. Thumbnail width
  @JsonKey(name: 'thumbnail_width')
  final int? thumbnailWidth;

  /// Optional. Thumbnail height
  @JsonKey(name: 'thumbnail_height')
  final int? thumbnailHeight;

  /// Constructs a [InlineQueryResultLocation] instance.
  const InlineQueryResultLocation({
    
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.title,
    this.horizontalAccuracy,
    this.livePeriod,
    this.heading,
    this.proximityAlertRadius,
    this.replyMarkup,
    this.inputMessageContent,
    this.thumbnailUrl,
    this.thumbnailWidth,
    this.thumbnailHeight,
  }) : type = 'location';

  /// Creates a [InlineQueryResultLocation] instance from a JSON map.
  factory InlineQueryResultLocation.fromJson(Map<String, dynamic> json) => _$InlineQueryResultLocationFromJson(json);

  /// Converts a [InlineQueryResultLocation] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultLocationToJson(this);
}
