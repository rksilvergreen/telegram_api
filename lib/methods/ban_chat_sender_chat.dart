part of '../telegram_api.dart';

/// Use this method to ban a channel chat in a supergroup or a channel. Until the chat is unbanned, the owner of the banned chat won't be able to send messages on behalf of any of their channels. The bot must be an administrator in the supergroup or channel for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class BanChatSenderChat {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target sender chat
  @JsonKey(name: 'sender_chat_id')
  final int senderChatId;

  /// Constructs a [BanChatSenderChat] instance.
  const BanChatSenderChat({required this.chatId, required this.senderChatId});

  /// Creates a [BanChatSenderChat] instance from a JSON map.
  factory BanChatSenderChat.fromJson(Map<String, dynamic> json) => _$BanChatSenderChatFromJson(json);

  /// Converts a [BanChatSenderChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BanChatSenderChatToJson(this);
}
