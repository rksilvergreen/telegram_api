part of '../telegram_api.dart';

/// This object represents an inline button that switches the current user to inline mode in a chosen chat, with an optional default inline query.
@JsonSerializable()
class SwitchInlineQueryChosenChat {
  /// Optional. The default inline query to be inserted in the input field. If left empty, only the bot's username will be inserted
  final String? query;

  /// Optional. True, if private chats with users can be chosen
  @JsonKey(name: 'allow_user_chats')
  final bool? allowUserChats;

  /// Optional. True, if private chats with bots can be chosen
  @JsonKey(name: 'allow_bot_chats')
  final bool? allowBotChats;

  /// Optional. True, if group and supergroup chats can be chosen
  @JsonKey(name: 'allow_group_chats')
  final bool? allowGroupChats;

  /// Optional. True, if channel chats can be chosen
  @JsonKey(name: 'allow_channel_chats')
  final bool? allowChannelChats;

  /// Constructs a [SwitchInlineQueryChosenChat] instance.
  const SwitchInlineQueryChosenChat({
    this.query,
    this.allowUserChats,
    this.allowBotChats,
    this.allowGroupChats,
    this.allowChannelChats,
  });

  /// Creates a [SwitchInlineQueryChosenChat] instance from a JSON map.
  factory SwitchInlineQueryChosenChat.fromJson(Map<String, dynamic> json) =>
      _$SwitchInlineQueryChosenChatFromJson(json);

  /// Converts a [SwitchInlineQueryChosenChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SwitchInlineQueryChosenChatToJson(this);
}
