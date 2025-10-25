part of '../telegram_api.dart';

/// Use this method to get a list of administrators in a chat, which aren't bots. Returns an Array of ChatMember objects.
@JsonSerializable()
class GetChatAdministrators {
  /// Unique identifier for the target chat or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [GetChatAdministrators] instance.
  const GetChatAdministrators({required this.chatId});

  /// Creates a [GetChatAdministrators] instance from a JSON map.
  factory GetChatAdministrators.fromJson(Map<String, dynamic> json) => _$GetChatAdministratorsFromJson(json);

  /// Converts a [GetChatAdministrators] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetChatAdministratorsToJson(this);
}
