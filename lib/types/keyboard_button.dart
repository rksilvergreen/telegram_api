part of '../telegram_api.dart';

/// This object represents one button of the reply keyboard. At most one of the optional fields must be used to specify type of the button. For simple text buttons, String can be used instead of this object to specify the button text. Note: request_users and request_chat options will only work in Telegram versions released after 3 February, 2023. Older clients will display unsupported message.
@JsonSerializable()
class KeyboardButton {
  /// Text of the button. If none of the optional fields are used, it will be sent as a message when the button is pressed
  final String text;

  /// Optional. If specified, pressing the button will open a list of suitable users. Identifiers of selected users will be sent to the bot in a "users_shared" service message. Available in private chats only.
  @JsonKey(name: 'request_users')
  final KeyboardButtonRequestUsers? requestUsers;

  /// Optional. If specified, pressing the button will open a list of suitable chats. Tapping on a chat will send its identifier to the bot in a "chat_shared" service message. Available in private chats only.
  @JsonKey(name: 'request_chat')
  final KeyboardButtonRequestChat? requestChat;

  /// Optional. If True, the user's phone number will be sent as a contact when the button is pressed. Available in private chats only.
  @JsonKey(name: 'request_contact')
  final bool? requestContact;

  /// Optional. If True, the user's current location will be sent when the button is pressed. Available in private chats only.
  @JsonKey(name: 'request_location')
  final bool? requestLocation;

  /// Optional. If specified, the user will be asked to create a poll and send it to the bot when the button is pressed. Available in private chats only.
  @JsonKey(name: 'request_poll')
  final KeyboardButtonPollType? requestPoll;

  /// Optional. If specified, the described Web App will be launched when the button is pressed. The Web App will be able to send a "web_app_data" service message. Available in private chats only.
  @JsonKey(name: 'web_app')
  final WebAppInfo? webApp;

  /// Constructs a [KeyboardButton] instance.
  const KeyboardButton({
    required this.text,
    this.requestUsers,
    this.requestChat,
    this.requestContact,
    this.requestLocation,
    this.requestPoll,
    this.webApp,
  });

  /// Creates a [KeyboardButton] instance from a JSON map.
  factory KeyboardButton.fromJson(Map<String, dynamic> json) => _$KeyboardButtonFromJson(json);

  /// Converts a [KeyboardButton] instance to a JSON map.
  Map<String, dynamic> toJson() => _$KeyboardButtonToJson(this);
}
