part of '../telegram_api.dart';

/// This object represents a message about the completion of a giveaway with public winners.
@JsonSerializable()
class GiveawayWinners {
  /// The chat that created the giveaway
  final Chat chat;

  /// Identifier of the message with the giveaway in the chat
  @JsonKey(name: 'giveaway_message_id')
  final int giveawayMessageId;

  /// Point in time (Unix timestamp) when winners of the giveaway were selected
  @JsonKey(name: 'winners_selection_date')
  final int winnersSelectionDate;

  /// Total number of winners in the giveaway
  @JsonKey(name: 'winner_count')
  final int winnerCount;

  /// List of up to 100 winners of the giveaway
  final List<User> winners;

  /// Optional. The number of other chats the user had to join in order to be eligible for the giveaway
  @JsonKey(name: 'additional_chat_count')
  final int? additionalChatCount;

  /// Optional. The number of Telegram Stars that were split between giveaway winners; for Telegram Star giveaways only
  @JsonKey(name: 'prize_star_count')
  final int? prizeStarCount;

  /// Optional. The number of months the Telegram Premium subscription won from the giveaway will be active for; for Telegram Premium giveaways only
  @JsonKey(name: 'premium_subscription_month_count')
  final int? premiumSubscriptionMonthCount;

  /// Optional. Number of undistributed prizes
  @JsonKey(name: 'unclaimed_prize_count')
  final int? unclaimedPrizeCount;

  /// Optional. True, if only users who had joined the chats after the giveaway started were eligible to win
  @JsonKey(name: 'only_new_members')
  final bool? onlyNewMembers;

  /// Optional. True, if the giveaway was canceled because the payment for it was refunded
  @JsonKey(name: 'was_refunded')
  final bool? wasRefunded;

  /// Optional. Description of additional giveaway prize
  @JsonKey(name: 'prize_description')
  final String? prizeDescription;

  /// Constructs a [GiveawayWinners] instance.
  const GiveawayWinners({
    required this.chat,
    required this.giveawayMessageId,
    required this.winnersSelectionDate,
    required this.winnerCount,
    required this.winners,
    this.additionalChatCount,
    this.prizeStarCount,
    this.premiumSubscriptionMonthCount,
    this.unclaimedPrizeCount,
    this.onlyNewMembers,
    this.wasRefunded,
    this.prizeDescription,
  });

  /// Creates a [GiveawayWinners] instance from a JSON map.
  factory GiveawayWinners.fromJson(Map<String, dynamic> json) => _$GiveawayWinnersFromJson(json);

  /// Converts a [GiveawayWinners] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiveawayWinnersToJson(this);
}
