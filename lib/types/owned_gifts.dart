part of '../telegram_api.dart';

/// Contains the list of gifts received and owned by a user or a chat.
@JsonSerializable()
class OwnedGifts {
  /// The total number of gifts owned by the user or the chat
  @JsonKey(name: 'total_count')
  final int totalCount;

  /// The list of gifts
  final List<OwnedGift> gifts;

  /// Optional. Offset for the next request. If empty, then there are no more results
  @JsonKey(name: 'next_offset')
  final String? nextOffset;

  /// Constructs a [OwnedGifts] instance.
  const OwnedGifts({required this.totalCount, required this.gifts, this.nextOffset});

  /// Creates a [OwnedGifts] instance from a JSON map.
  factory OwnedGifts.fromJson(Map<String, dynamic> json) => _$OwnedGiftsFromJson(json);

  /// Converts a [OwnedGifts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$OwnedGiftsToJson(this);
}
