part of '../telegram_api.dart';

/// Use this method to get the current value of the bot's menu button in a private chat, or the default menu button. Returns MenuButton on success.
@JsonSerializable()
class GetChatMenuButton {
  /// Unique identifier for the target private chat. If not specified, default bot's menu button will be returned
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Constructs a [GetChatMenuButton] instance.
  const GetChatMenuButton({this.chatId});

  /// Creates a [GetChatMenuButton] instance from a JSON map.
  factory GetChatMenuButton.fromJson(Map<String, dynamic> json) => _$GetChatMenuButtonFromJson(json);

  /// Converts a [GetChatMenuButton] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetChatMenuButtonToJson(this);
}
