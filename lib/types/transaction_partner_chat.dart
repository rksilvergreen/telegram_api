part of '../telegram_api.dart';

/// Describes a transaction with a chat.
@JsonSerializable()
class TransactionPartnerChat extends TransactionPartner {
  /// Type of the transaction partner, always "chat"
  final String type;

  /// Information about the chat
  final Chat chat;

  /// Optional. The gift sent to the chat by the bot
  final Gift? gift;

  /// Constructs a [TransactionPartnerChat] instance.
  const TransactionPartnerChat({ required this.chat, this.gift}) : type = 'chat';

  /// Creates a [TransactionPartnerChat] instance from a JSON map.
  factory TransactionPartnerChat.fromJson(Map<String, dynamic> json) => _$TransactionPartnerChatFromJson(json);

  /// Converts a [TransactionPartnerChat] instance to a JSON map.
  @override
  Map<String, dynamic> toJson() => _$TransactionPartnerChatToJson(this);
}
