part of '../telegram_api.dart';

/// This object defines the criteria used to request a suitable chat. Information about the selected chat will be shared with the bot when the corresponding button is pressed. The bot will be granted requested rights in the chat if appropriate. More about requesting chats: https://core.telegram.org/bots/features#chat-and-user-selection.
@JsonSerializable()
class KeyboardButtonRequestChat {
  /// Signed 32-bit identifier of the request, which will be received back in the ChatShared object. Must be unique within the message
  @JsonKey(name: 'request_id')
  final int requestId;

  /// Pass True to request a channel chat, pass False to request a group or a supergroup chat.
  @JsonKey(name: 'chat_is_channel')
  final bool chatIsChannel;

  /// Optional. Pass True to request a forum supergroup, pass False to request a non-forum chat. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'chat_is_forum')
  final bool? chatIsForum;

  /// Optional. Pass True to request a supergroup or a channel with a username, pass False to request a chat without a username. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'chat_has_username')
  final bool? chatHasUsername;

  /// Optional. Pass True to request a chat owned by the user. Otherwise, no additional restrictions are applied.
  @JsonKey(name: 'chat_is_created')
  final bool? chatIsCreated;

  /// Optional. A JSON-serialized object listing the required administrator rights of the user in the chat. The rights must be a superset of bot_administrator_rights. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'user_administrator_rights')
  final ChatAdministratorRights? userAdministratorRights;

  /// Optional. A JSON-serialized object listing the required administrator rights of the bot in the chat. The rights must be a subset of user_administrator_rights. If not specified, no additional restrictions are applied.
  @JsonKey(name: 'bot_administrator_rights')
  final ChatAdministratorRights? botAdministratorRights;

  /// Optional. Pass True to request a chat with the bot as a member. Otherwise, no additional restrictions are applied.
  @JsonKey(name: 'bot_is_member')
  final bool? botIsMember;

  /// Optional. Pass True to request the chat's title
  @JsonKey(name: 'request_title')
  final bool? requestTitle;

  /// Optional. Pass True to request the chat's username
  @JsonKey(name: 'request_username')
  final bool? requestUsername;

  /// Optional. Pass True to request the chat's photo
  @JsonKey(name: 'request_photo')
  final bool? requestPhoto;

  /// Constructs a [KeyboardButtonRequestChat] instance.
  const KeyboardButtonRequestChat({
    required this.requestId,
    required this.chatIsChannel,
    this.chatIsForum,
    this.chatHasUsername,
    this.chatIsCreated,
    this.userAdministratorRights,
    this.botAdministratorRights,
    this.botIsMember,
    this.requestTitle,
    this.requestUsername,
    this.requestPhoto,
  });

  /// Creates a [KeyboardButtonRequestChat] instance from a JSON map.
  factory KeyboardButtonRequestChat.fromJson(Map<String, dynamic> json) => _$KeyboardButtonRequestChatFromJson(json);

  /// Converts a [KeyboardButtonRequestChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$KeyboardButtonRequestChatToJson(this);
}
