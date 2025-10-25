part of '../telegram_api.dart';

/// This object represents a message about a scheduled giveaway.
@JsonSerializable()
class Giveaway {
  /// The list of chats which the user must join to participate in the giveaway
  final List<Chat> chats;

  /// Point in time (Unix timestamp) when winners of the giveaway will be selected
  @JsonKey(name: 'winners_selection_date')
  final int winnersSelectionDate;

  /// The number of users which are supposed to be selected as winners of the giveaway
  @JsonKey(name: 'winner_count')
  final int winnerCount;

  /// Optional. True, if only users who join the chats after the giveaway started should be eligible to win
  @JsonKey(name: 'only_new_members')
  final bool? onlyNewMembers;

  /// Optional. True, if the list of giveaway winners will be visible to everyone
  @JsonKey(name: 'has_public_winners')
  final bool? hasPublicWinners;

  /// Optional. Description of additional giveaway prize
  @JsonKey(name: 'prize_description')
  final String? prizeDescription;

  /// Optional. A list of two-letter ISO 3166-1 alpha-2 country codes indicating the countries from which eligible users for the giveaway must come. If empty, then all users can participate in the giveaway. Users with a phone number that was bought on Fragment can always participate in giveaways.
  @JsonKey(name: 'country_codes')
  final List<String>? countryCodes;

  /// Optional. The number of Telegram Stars to be split between giveaway winners; for Telegram Star giveaways only
  @JsonKey(name: 'prize_star_count')
  final int? prizeStarCount;

  /// Optional. The number of months the Telegram Premium subscription won from the giveaway will be active for; for Telegram Premium giveaways only
  @JsonKey(name: 'premium_subscription_month_count')
  final int? premiumSubscriptionMonthCount;

  /// Constructs a [Giveaway] instance.
  const Giveaway({
    required this.chats,
    required this.winnersSelectionDate,
    required this.winnerCount,
    this.onlyNewMembers,
    this.hasPublicWinners,
    this.prizeDescription,
    this.countryCodes,
    this.prizeStarCount,
    this.premiumSubscriptionMonthCount,
  });

  /// Creates a [Giveaway] instance from a JSON map.
  factory Giveaway.fromJson(Map<String, dynamic> json) => _$GiveawayFromJson(json);

  /// Converts a [Giveaway] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiveawayToJson(this);
}
