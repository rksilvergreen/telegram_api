part of '../telegram_api.dart';

/// Use this method to send a game. On success, the sent Message is returned.
@JsonSerializable()
class SendGame {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat. Games can't be sent to channel direct messages chats and channel chats.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Short name of the game, serves as the unique identifier for the game. Set up your games via @BotFather.
  @JsonKey(name: 'game_short_name')
  final String gameShortName;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// A JSON-serialized object for an inline keyboard. If empty, one 'Play game_title' button will be shown. If not empty, the first button must launch the game.
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendGame] instance.
  const SendGame({
    required this.chatId,
    required this.gameShortName,
    this.businessConnectionId,
    this.messageThreadId,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendGame] instance from a JSON map.
  factory SendGame.fromJson(Map<String, dynamic> json) => _$SendGameFromJson(json);

  /// Converts a [SendGame] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendGameToJson(this);
}
