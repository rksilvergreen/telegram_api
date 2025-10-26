part of '../telegram_api.dart';

/// Describes a transaction with a chat.
@JsonSerializable()
class TransactionPartnerChat {
  /// Type of the transaction partner, always "chat"
  final String type;

  /// Information about the chat
  final Chat chat;

  /// Optional. The gift sent to the chat by the bot
  final Gift? gift;

  /// Constructs a [TransactionPartnerChat] instance.
  const TransactionPartnerChat({required this.type, required this.chat, this.gift});

  /// Creates a [TransactionPartnerChat] instance from a JSON map.
  factory TransactionPartnerChat.fromJson(Map<String, dynamic> json) => _$TransactionPartnerChatFromJson(json);

  /// Converts a [TransactionPartnerChat] instance to a JSON map.
  Map<String, dynamic> toJson() => _$TransactionPartnerChatToJson(this);
}
