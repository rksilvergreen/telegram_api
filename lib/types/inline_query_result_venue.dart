part of '../telegram_api.dart';

/// Represents a venue. By default, the venue will be sent by the user. Alternatively, you can use input_message_content to send a message with the specified content instead of the venue.
@JsonSerializable()
class InlineQueryResultVenue extends InlineQueryResult {
  /// Type of the result, must be venue
  final String type;

  /// Unique identifier for this result, 1-64 Bytes
  final String id;

  /// Latitude of the venue location in degrees
  final double latitude;

  /// Longitude of the venue location in degrees
  final double longitude;

  /// Title of the venue
  final String title;

  /// Address of the venue
  final String address;

  /// Optional. Foursquare identifier of the venue if known
  @JsonKey(name: 'foursquare_id')
  final String? foursquareId;

  /// Optional. Foursquare type of the venue, if known. (For example, "arts_entertainment/default", "arts_entertainment/aquarium" or "food/icecream".)
  @JsonKey(name: 'foursquare_type')
  final String? foursquareType;

  /// Optional. Google Places identifier of the venue
  @JsonKey(name: 'google_place_id')
  final String? googlePlaceId;

  /// Optional. Google Places type of the venue. (See supported types.)
  @JsonKey(name: 'google_place_type')
  final String? googlePlaceType;

  /// Optional. Inline keyboard attached to the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Optional. Content of the message to be sent instead of the venue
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

  /// Constructs a [InlineQueryResultVenue] instance.
  const InlineQueryResultVenue({
    
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.title,
    required this.address,
    this.foursquareId,
    this.foursquareType,
    this.googlePlaceId,
    this.googlePlaceType,
    this.replyMarkup,
    this.inputMessageContent,
    this.thumbnailUrl,
    this.thumbnailWidth,
    this.thumbnailHeight,
  }) : type = 'venue';

  /// Creates a [InlineQueryResultVenue] instance from a JSON map.
  factory InlineQueryResultVenue.fromJson(Map<String, dynamic> json) => _$InlineQueryResultVenueFromJson(json);

  /// Converts a [InlineQueryResultVenue] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$InlineQueryResultVenueToJson(this);
}
