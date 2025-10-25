part of '../telegram_api.dart';

/// Describes a service message about a change in the price of paid messages within a chat.
@JsonSerializable()
class PaidMessagePriceChanged {
  /// The new number of Telegram Stars that must be paid by non-administrator users of the supergroup chat for each sent message
  @JsonKey(name: 'paid_message_star_count')
  final int paidMessageStarCount;

  /// Constructs a [PaidMessagePriceChanged] instance.
  const PaidMessagePriceChanged({required this.paidMessageStarCount});

  /// Creates a [PaidMessagePriceChanged] instance from a JSON map.
  factory PaidMessagePriceChanged.fromJson(Map<String, dynamic> json) => _$PaidMessagePriceChangedFromJson(json);

  /// Converts a [PaidMessagePriceChanged] instance to a JSON map.
  Map<String, dynamic> toJson() => _$PaidMessagePriceChangedToJson(this);
}
