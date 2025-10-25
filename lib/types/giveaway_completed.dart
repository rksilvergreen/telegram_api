part of '../telegram_api.dart';

/// This object represents a service message about the completion of a giveaway without public winners.
@JsonSerializable()
class GiveawayCompleted {
  /// Number of winners in the giveaway
  @JsonKey(name: 'winner_count')
  final int winnerCount;

  /// Optional. Number of undistributed prizes
  @JsonKey(name: 'unclaimed_prize_count')
  final int? unclaimedPrizeCount;

  /// Optional. Message with the giveaway that was completed, if it wasn't deleted
  @JsonKey(name: 'giveaway_message')
  final Message? giveawayMessage;

  /// Optional. True, if the giveaway is a Telegram Star giveaway. Otherwise, currently, the giveaway is a Telegram Premium giveaway.
  @JsonKey(name: 'is_star_giveaway')
  final bool? isStarGiveaway;

  /// Constructs a [GiveawayCompleted] instance.
  const GiveawayCompleted({
    required this.winnerCount,
    this.unclaimedPrizeCount,
    this.giveawayMessage,
    this.isStarGiveaway,
  });

  /// Creates a [GiveawayCompleted] instance from a JSON map.
  factory GiveawayCompleted.fromJson(Map<String, dynamic> json) => _$GiveawayCompletedFromJson(json);

  /// Converts a [GiveawayCompleted] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiveawayCompletedToJson(this);
}
