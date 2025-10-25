part of '../telegram_api.dart';

/// Use this method to send answers to callback queries sent from inline keyboards. The answer will be displayed to the user as a notification at the top of the chat screen or as an alert. On success, True is returned.
@JsonSerializable()
class AnswerCallbackQuery {
  /// Unique identifier for the query to be answered
  @JsonKey(name: 'callback_query_id')
  final String callbackQueryId;

  /// Text of the notification. If not specified, nothing will be shown to the user, 0-200 characters
  final String? text;

  /// If True, an alert will be shown by the client instead of a notification at the top of the chat screen. Defaults to false.
  @JsonKey(name: 'show_alert')
  final bool? showAlert;

  /// URL that will be opened by the user's client. If you have created a Game and accepted the conditions via @BotFather, specify the URL that opens your game - note that this will only work if the query comes from a callback_game button. Otherwise, you may use links like t.me/your_bot?start=XXXX that open your bot with a parameter.
  final String? url;

  /// The maximum amount of time in seconds that the result of the callback query may be cached client-side. Telegram apps will support caching starting in version 3.14. Defaults to 0.
  @JsonKey(name: 'cache_time')
  final int? cacheTime;

  /// Constructs a [AnswerCallbackQuery] instance.
  const AnswerCallbackQuery({required this.callbackQueryId, this.text, this.showAlert, this.url, this.cacheTime});

  /// Creates a [AnswerCallbackQuery] instance from a JSON map.
  factory AnswerCallbackQuery.fromJson(Map<String, dynamic> json) => _$AnswerCallbackQueryFromJson(json);

  /// Converts a [AnswerCallbackQuery] instance to a JSON map.
  Map<String, dynamic> toJson() => _$AnswerCallbackQueryToJson(this);
}
