part of '../telegram_api.dart';

/// Represents a result of an inline query that was chosen by the user and sent to their chat partner. Note: It is necessary to enable inline feedback via @BotFather in order to receive these objects in updates.
@JsonSerializable()
class ChosenInlineResult {
  /// The unique identifier for the result that was chosen
  @JsonKey(name: 'result_id')
  final String resultId;

  /// The user that chose the result
  final User from;

  /// Optional. Sender location, only for bots that require user location
  final Location? location;

  /// Optional. Identifier of the sent inline message. Available only if there is an inline keyboard attached to the message. Will be also received in callback queries and can be used to edit the message.
  @JsonKey(name: 'inline_message_id')
  final String? inlineMessageId;

  /// The query that was used to obtain the result
  final String query;

  /// Constructs a [ChosenInlineResult] instance.
  const ChosenInlineResult({
    required this.resultId,
    required this.from,
    required this.query,
    this.location,
    this.inlineMessageId,
  });

  /// Creates a [ChosenInlineResult] instance from a JSON map.
  factory ChosenInlineResult.fromJson(Map<String, dynamic> json) => _$ChosenInlineResultFromJson(json);

  /// Converts a [ChosenInlineResult] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ChosenInlineResultToJson(this);
}
