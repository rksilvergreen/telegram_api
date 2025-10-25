part of '../telegram_api.dart';

/// This object represents a service message about the creation of a scheduled giveaway.
@JsonSerializable()
class GiveawayCreated {
  /// Optional. The number of Telegram Stars to be split between giveaway winners; for Telegram Star giveaways only
  @JsonKey(name: 'prize_star_count')
  final int? prizeStarCount;

  /// Constructs a [GiveawayCreated] instance.
  const GiveawayCreated({this.prizeStarCount});

  /// Creates a [GiveawayCreated] instance from a JSON map.
  factory GiveawayCreated.fromJson(Map<String, dynamic> json) => _$GiveawayCreatedFromJson(json);

  /// Converts a [GiveawayCreated] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GiveawayCreatedToJson(this);
}
