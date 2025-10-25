part of '../telegram_api.dart';

/// Converts a given regular gift to Telegram Stars. Requires the can_convert_gifts_to_stars business bot right. Returns True on success.
@JsonSerializable()
class ConvertGiftToStars {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier of the regular gift that should be converted to Telegram Stars
  @JsonKey(name: 'owned_gift_id')
  final String ownedGiftId;

  /// Constructs a [ConvertGiftToStars] instance.
  const ConvertGiftToStars({required this.businessConnectionId, required this.ownedGiftId});

  /// Creates a [ConvertGiftToStars] instance from a JSON map.
  factory ConvertGiftToStars.fromJson(Map<String, dynamic> json) => _$ConvertGiftToStarsFromJson(json);

  /// Converts a [ConvertGiftToStars] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ConvertGiftToStarsToJson(this);
}
