part of '../telegram_api.dart';

/// Allows the bot to cancel or re-enable extension of a subscription paid in Telegram Stars. Returns True on success.
@JsonSerializable()
class EditUserStarSubscription {
  /// Identifier of the user whose subscription will be edited
  @JsonKey(name: 'user_id')
  final int userId;

  /// Telegram payment identifier for the subscription
  @JsonKey(name: 'telegram_payment_charge_id')
  final String telegramPaymentChargeId;

  /// Pass True to cancel extension of the user subscription; the subscription must be active up to the end of the current subscription period. Pass False to allow the user to re-enable a subscription that was previously canceled by the bot.
  @JsonKey(name: 'is_canceled')
  final bool isCanceled;

  /// Constructs a [EditUserStarSubscription] instance.
  const EditUserStarSubscription({
    required this.userId,
    required this.telegramPaymentChargeId,
    required this.isCanceled,
  });

  /// Creates a [EditUserStarSubscription] instance from a JSON map.
  factory EditUserStarSubscription.fromJson(Map<String, dynamic> json) => _$EditUserStarSubscriptionFromJson(json);

  /// Converts a [EditUserStarSubscription] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditUserStarSubscriptionToJson(this);
}
