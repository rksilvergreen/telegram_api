part of '../telegram_api.dart';

/// This object is received when messages are deleted from a connected business account.
@JsonSerializable()
class BusinessMessagesDeleted {
  /// Unique identifier of the business connection
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Information about a chat in the business account. The bot may not have access to the chat or the corresponding user.
  final Chat chat;

  /// The list of identifiers of deleted messages in the chat of the business account
  @JsonKey(name: 'message_ids')
  final List<int> messageIds;

  /// Constructs a [BusinessMessagesDeleted] instance.
  const BusinessMessagesDeleted({required this.businessConnectionId, required this.chat, required this.messageIds});

  /// Creates a [BusinessMessagesDeleted] instance from a JSON map.
  factory BusinessMessagesDeleted.fromJson(Map<String, dynamic> json) => _$BusinessMessagesDeletedFromJson(json);

  /// Converts a [BusinessMessagesDeleted] instance to a JSON map.
  Map<String, dynamic> toJson() => _$BusinessMessagesDeletedToJson(this);
}
