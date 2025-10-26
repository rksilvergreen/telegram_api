part of '../telegram_api.dart';

/// The boost was obtained by the creation of a Telegram Premium or a Telegram Star giveaway. This boosts the chat 4 times for the duration of the corresponding Telegram Premium subscription for Telegram Premium giveaways and prize_star_count / 500 times for one year for Telegram Star giveaways.
@JsonSerializable()
class ChatBoostSourceGiveaway extends ChatBoostSource {
  /// Source of the boost, always "giveaway"
  final String source;

  /// Identifier of a message in the chat with the giveaway; the message could have been deleted already. May be 0 if the message isn't sent yet.
  @JsonKey(name: 'giveaway_message_id')
  final int giveawayMessageId;

  /// Optional. User that won the prize in the giveaway if any; for Telegram Premium giveaways only
  final User? user;

  /// Optional. The number of Telegram Stars to be split between giveaway winners; for Telegram Star giveaways only
  @JsonKey(name: 'prize_star_count')
  final int? prizeStarCount;

  /// Optional. True, if the giveaway was completed, but there was no user to win the prize
  @JsonKey(name: 'is_unclaimed')
  final bool? isUnclaimed;

  /// Constructs a [ChatBoostSourceGiveaway] instance.
  const ChatBoostSourceGiveaway({
    
    required this.giveawayMessageId,
    this.user,
    this.prizeStarCount,
    this.isUnclaimed,
  }) : source = 'giveaway';

  /// Creates a [ChatBoostSourceGiveaway] instance from a JSON map.
  factory ChatBoostSourceGiveaway.fromJson(Map<String, dynamic> json) => _$ChatBoostSourceGiveawayFromJson(json);

  /// Converts a [ChatBoostSourceGiveaway] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$ChatBoostSourceGiveawayToJson(this);
}
