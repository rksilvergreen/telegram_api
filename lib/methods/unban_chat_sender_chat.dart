part of '../telegram_api.dart';

/// Use this method to unban a previously banned channel chat in a supergroup or channel. The bot must be an administrator for this to work and must have the appropriate administrator rights. Returns True on success.
@JsonSerializable()
class UnbanChatSenderChat {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier of the target sender chat
  @JsonKey(name: 'sender_chat_id')
  final int senderChatId;

  /// Constructs a [UnbanChatSenderChat] instance.
  const UnbanChatSenderChat({required this.chatId, required this.senderChatId});

  /// Creates a [UnbanChatSenderChat] instance from a JSON map.
  factory UnbanChatSenderChat.fromJson(Map<String, dynamic> json) => _$UnbanChatSenderChatFromJson(json);

  /// Converts a [UnbanChatSenderChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UnbanChatSenderChatToJson(this);
}
