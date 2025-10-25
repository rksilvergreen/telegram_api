part of '../telegram_api.dart';

/// This object represents a venue.
@JsonSerializable()
class Venue {
  /// Venue location. Can't be a live location
  final Location location;

  /// Name of the venue
  final String title;

  /// Address of the venue
  final String address;

  /// Optional. Foursquare identifier of the venue
  @JsonKey(name: 'foursquare_id')
  final String? foursquareId;

  /// Optional. Foursquare type of the venue. (For example, "arts_entertainment/default", "arts_entertainment/aquarium" or "food/icecream".)
  @JsonKey(name: 'foursquare_type')
  final String? foursquareType;

  /// Optional. Google Places identifier of the venue
  @JsonKey(name: 'google_place_id')
  final String? googlePlaceId;

  /// Optional. Google Places type of the venue. (See supported types.)
  @JsonKey(name: 'google_place_type')
  final String? googlePlaceType;

  /// Constructs a [Venue] instance.
  const Venue({
    required this.location,
    required this.title,
    required this.address,
    this.foursquareId,
    this.foursquareType,
    this.googlePlaceId,
    this.googlePlaceType,
  });

  /// Creates a [Venue] instance from a JSON map.
  factory Venue.fromJson(Map<String, dynamic> json) => _$VenueFromJson(json);

  /// Converts a [Venue] instance to a JSON map.
  Map<String, dynamic> toJson() => _$VenueToJson(this);
}
