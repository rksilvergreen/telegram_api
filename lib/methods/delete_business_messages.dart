part of '../telegram_api.dart';

/// Delete messages on behalf of a business account. Requires the can_delete_sent_messages business bot right to delete messages sent by the bot itself, or the can_delete_all_messages business bot right to delete any message. Returns True on success.
@JsonSerializable()
class DeleteBusinessMessages {
  /// Unique identifier of the business connection on behalf of which to delete the messages
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// A JSON-serialized list of 1-100 identifiers of messages to delete. All messages must be from the same chat. See deleteMessage for limitations on which messages can be deleted
  @JsonKey(name: 'message_ids')
  final List<int> messageIds;

  /// Constructs a [DeleteBusinessMessages] instance.
  const DeleteBusinessMessages({required this.businessConnectionId, required this.messageIds});

  /// Creates a [DeleteBusinessMessages] instance from a JSON map.
  factory DeleteBusinessMessages.fromJson(Map<String, dynamic> json) => _$DeleteBusinessMessagesFromJson(json);

  /// Converts a [DeleteBusinessMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteBusinessMessagesToJson(this);
}
