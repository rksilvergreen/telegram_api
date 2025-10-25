part of '../telegram_api.dart';

/// Once the user has confirmed their payment and shipping details, the Bot API sends the final confirmation in the form of an Update with the field pre_checkout_query. Use this method to respond to such pre-checkout queries. On success, True is returned. Note: The Bot API must receive an answer within 10 seconds after the pre-checkout query was sent.
@JsonSerializable()
class AnswerPreCheckoutQuery {
  /// Unique identifier for the query to be answered
  @JsonKey(name: 'pre_checkout_query_id')
  final String preCheckoutQueryId;

  /// Specify True if everything is alright (goods are available, etc.) and the bot is ready to proceed with the order. Use False if there are any problems.
  final bool ok;

  /// Required if ok is False. Error message in human readable form that explains the reason for failure to proceed with the checkout (e.g. "Sorry, somebody just bought the last of our amazing black T-shirts while you were busy filling out your payment details. Please choose a different color or garment!"). Telegram will display this message to the user.
  @JsonKey(name: 'error_message')
  final String? errorMessage;

  /// Constructs a [AnswerPreCheckoutQuery] instance.
  const AnswerPreCheckoutQuery({required this.preCheckoutQueryId, required this.ok, this.errorMessage});

  /// Creates a [AnswerPreCheckoutQuery] instance from a JSON map.
  factory AnswerPreCheckoutQuery.fromJson(Map<String, dynamic> json) => _$AnswerPreCheckoutQueryFromJson(json);

  /// Converts a [AnswerPreCheckoutQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AnswerPreCheckoutQueryToJson(this);
}
