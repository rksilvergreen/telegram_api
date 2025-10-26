part of '../telegram_api.dart';

/// This object represents one button of an inline keyboard. Exactly one of the optional fields must be used to specify type of the button.
@JsonSerializable()
class InlineKeyboardButton {
  /// Label text on the button
  final String text;

  /// Optional. HTTP or tg:// URL to be opened when the button is pressed. Links tg://user?id=<user_id> can be used to mention a user by their identifier without using a username, if this is allowed by their privacy settings.
  final String? url;

  /// Optional. Data to be sent in a callback query to the bot when the button is pressed, 1-64 bytes
  @JsonKey(name: 'callback_data')
  final String? callbackData;

  /// Optional. Description of the Web App that will be launched when the user presses the button. The Web App will be able to send an arbitrary message on behalf of the user using the method answerWebAppQuery. Available only in private chats between a user and the bot. Not supported for messages sent on behalf of a Telegram Business account.
  @JsonKey(name: 'web_app')
  final WebAppInfo? webApp;

  /// Optional. An HTTPS URL used to automatically authorize the user. Can be used as a replacement for the Telegram Login Widget.
  @JsonKey(name: 'login_url')
  final LoginUrl? loginUrl;

  /// Optional. If set, pressing the button will prompt the user to select one of their chats, open that chat and insert the bot's username and the specified inline query in the input field. May be empty, in which case just the bot's username will be inserted. Not supported for messages sent in channel direct messages chats and on behalf of a Telegram Business account.
  @JsonKey(name: 'switch_inline_query')
  final String? switchInlineQuery;

  /// Optional. If set, pressing the button will insert the bot's username and the specified inline query in the current chat's input field. May be empty, in which case only the bot's username will be inserted. This offers a quick way for the user to open your bot in inline mode in the same chat - good for selecting something from multiple options. Not supported in channels and for messages sent in channel direct messages chats and on behalf of a Telegram Business account.
  @JsonKey(name: 'switch_inline_query_current_chat')
  final String? switchInlineQueryCurrentChat;

  /// Optional. If set, pressing the button will prompt the user to select one of their chats of the specified type, open that chat and insert the bot's username and the specified inline query in the input field. Not supported for messages sent in channel direct messages chats and on behalf of a Telegram Business account.
  @JsonKey(name: 'switch_inline_query_chosen_chat')
  final SwitchInlineQueryChosenChat? switchInlineQueryChosenChat;

  /// Optional. Description of the button that copies the specified text to the clipboard.
  @JsonKey(name: 'copy_text')
  final CopyTextButton? copyText;

  /// Optional. Description of the game that will be launched when the user presses the button. NOTE: This type of button must always be the first button in the first row.
  @JsonKey(name: 'callback_game')
  final CallbackGame? callbackGame;

  /// Optional. Specify True, to send a Pay button. Substrings "⭐" and "XTR" in the buttons's text will be replaced with a Telegram Star icon. NOTE: This type of button must always be the first button in the first row and can only be used in invoice messages.
  final bool? pay;

  /// Constructs a [InlineKeyboardButton] instance.
  const InlineKeyboardButton({
    required this.text,
    this.url,
    this.callbackData,
    this.webApp,
    this.loginUrl,
    this.switchInlineQuery,
    this.switchInlineQueryCurrentChat,
    this.switchInlineQueryChosenChat,
    this.copyText,
    this.callbackGame,
    this.pay,
  });

  /// Creates a [InlineKeyboardButton] instance from a JSON map.
  factory InlineKeyboardButton.fromJson(Map<String, dynamic> json) => _$InlineKeyboardButtonFromJson(json);

  /// Converts a [InlineKeyboardButton] instance to a JSON map.
  Map<String, dynamic> toJson() => _$InlineKeyboardButtonToJson(this);
}
