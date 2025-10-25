part of '../telegram_api.dart';

/// Use this method to change the bot's menu button in a private chat, or the default menu button. Returns True on success.
@JsonSerializable()
class SetChatMenuButton {
  /// Unique identifier for the target private chat. If not specified, default bot's menu button will be changed
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// A JSON-serialized object for the bot's new menu button. Defaults to MenuButtonDefault
  @JsonKey(name: 'menu_button')
  final MenuButton? menuButton;

  /// Constructs a [SetChatMenuButton] instance.
  const SetChatMenuButton({this.chatId, this.menuButton});

  /// Creates a [SetChatMenuButton] instance from a JSON map.
  factory SetChatMenuButton.fromJson(Map<String, dynamic> json) => _$SetChatMenuButtonFromJson(json);

  /// Converts a [SetChatMenuButton] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SetChatMenuButtonToJson(this);
}
