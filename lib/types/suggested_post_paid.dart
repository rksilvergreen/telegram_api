part of '../telegram_api.dart';

/// Describes a service message about a successful payment for a suggested post.
@JsonSerializable()
class SuggestedPostPaid {
  /// Optional. Message containing the suggested post. Note that the Message object in this field will not contain the reply_to_message field even if it itself is a reply.
  @JsonKey(name: 'suggested_post_message')
  final Message? suggestedPostMessage;

  /// Currency in which the payment was made. Currently, one of "XTR" for Telegram Stars or "TON" for toncoins
  final String currency;

  /// Optional. The amount of the currency that was received by the channel in nanotoncoins; for payments in toncoins only
  final int? amount;

  /// Optional. The amount of Telegram Stars that was received by the channel; for payments in Telegram Stars only
  @JsonKey(name: 'star_amount')
  final StarAmount? starAmount;

  /// Constructs a [SuggestedPostPaid] instance.
  const SuggestedPostPaid({required this.currency, this.suggestedPostMessage, this.amount, this.starAmount});

  /// Creates a [SuggestedPostPaid] instance from a JSON map.
  factory SuggestedPostPaid.fromJson(Map<String, dynamic> json) => _$SuggestedPostPaidFromJson(json);

  /// Converts a [SuggestedPostPaid] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SuggestedPostPaidToJson(this);
}
