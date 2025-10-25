part of '../telegram_api.dart';

/// If you sent an invoice requesting a shipping address and the parameter is_flexible was specified, the Bot API will send an Update with a shipping_query field to the bot. Use this method to reply to shipping queries. On success, True is returned.
@JsonSerializable()
class AnswerShippingQuery {
  /// Unique identifier for the query to be answered
  @JsonKey(name: 'shipping_query_id')
  final String shippingQueryId;

  /// Pass True if delivery to the specified address is possible and False if there are any problems (for example, if delivery to the specified address is not possible)
  final bool ok;

  /// Required if ok is True. A JSON-serialized array of available shipping options.
  @JsonKey(name: 'shipping_options')
  final List<ShippingOption>? shippingOptions;

  /// Required if ok is False. Error message in human readable form that explains why it is impossible to complete the order (e.g. "Sorry, delivery to your desired address is unavailable"). Telegram will display this message to the user.
  @JsonKey(name: 'error_message')
  final String? errorMessage;

  /// Constructs a [AnswerShippingQuery] instance.
  const AnswerShippingQuery({required this.shippingQueryId, required this.ok, this.shippingOptions, this.errorMessage});

  /// Creates a [AnswerShippingQuery] instance from a JSON map.
  factory AnswerShippingQuery.fromJson(Map<String, dynamic> json) => _$AnswerShippingQueryFromJson(json);

  /// Converts a [AnswerShippingQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AnswerShippingQueryToJson(this);
}
