part of '../telegram_api.dart';

/// Represents the content of a venue message to be sent as the result of an inline query.
@JsonSerializable()
class InputVenueMessageContent extends InputMessageContent {
  /// Latitude of the venue in degrees
  final double latitude;

  /// Longitude of the venue in degrees
  final double longitude;

  /// Name of the venue
  final String title;

  /// Address of the venue
  final String address;

  /// Optional. Foursquare identifier of the venue, if known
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

  /// Constructs a [InputVenueMessageContent] instance.
  const InputVenueMessageContent({
    required this.latitude,
    required this.longitude,
    required this.title,
    required this.address,
    this.foursquareId,
    this.foursquareType,
    this.googlePlaceId,
    this.googlePlaceType,
  });

  /// Creates a [InputVenueMessageContent] instance from a JSON map.
  factory InputVenueMessageContent.fromJson(Map<String, dynamic> json) => _$InputVenueMessageContentFromJson(json);

  /// Converts a [InputVenueMessageContent] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InputVenueMessageContentToJson(this);
}
