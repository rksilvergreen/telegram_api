part of '../telegram_api.dart';

/// Returns the gifts received and owned by a managed business account. Requires the can_view_gifts_and_stars business bot right. Returns OwnedGifts on success.
@JsonSerializable()
class GetBusinessAccountGifts {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Pass True to exclude gifts that aren't saved to the account's profile page
  @JsonKey(name: 'exclude_unsaved')
  final bool? excludeUnsaved;

  /// Pass True to exclude gifts that are saved to the account's profile page
  @JsonKey(name: 'exclude_saved')
  final bool? excludeSaved;

  /// Pass True to exclude gifts that can be purchased an unlimited number of times
  @JsonKey(name: 'exclude_unlimited')
  final bool? excludeUnlimited;

  /// Pass True to exclude gifts that can be purchased a limited number of times
  @JsonKey(name: 'exclude_limited')
  final bool? excludeLimited;

  /// Pass True to exclude unique gifts
  @JsonKey(name: 'exclude_unique')
  final bool? excludeUnique;

  /// Pass True to sort results by gift price instead of send date. Sorting is applied before pagination.
  @JsonKey(name: 'sort_by_price')
  final bool? sortByPrice;

  /// Offset of the first entry to return as received from the previous request; use empty string to get the first chunk of results
  final String? offset;

  /// The maximum number of gifts to be returned; 1-100. Defaults to 100
  final int? limit;

  /// Constructs a [GetBusinessAccountGifts] instance.
  const GetBusinessAccountGifts({
    required this.businessConnectionId,
    this.excludeUnsaved,
    this.excludeSaved,
    this.excludeUnlimited,
    this.excludeLimited,
    this.excludeUnique,
    this.sortByPrice,
    this.offset,
    this.limit,
  });

  /// Creates a [GetBusinessAccountGifts] instance from a JSON map.
  factory GetBusinessAccountGifts.fromJson(Map<String, dynamic> json) => _$GetBusinessAccountGiftsFromJson(json);

  /// Converts a [GetBusinessAccountGifts] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetBusinessAccountGiftsToJson(this);
}
