part of '../telegram_api.dart';

/// Use this method to get up-to-date information about the chat. Returns a ChatFullInfo object on success.
@JsonSerializable()
class GetChat {
  /// Unique identifier for the target chat or username of the target supergroup or channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Constructs a [GetChat] instance.
  const GetChat({required this.chatId});

  /// Creates a [GetChat] instance from a JSON map.
  factory GetChat.fromJson(Map<String, dynamic> json) => _$GetChatFromJson(json);

  /// Converts a [GetChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$GetChatToJson(this);
}
