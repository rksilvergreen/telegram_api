part of '../telegram_api.dart';

/// Use this method to delete multiple messages simultaneously. If some of the specified messages can't be found, they are skipped. Returns True on success.
@JsonSerializable()
class DeleteMessages {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// A JSON-serialized list of 1-100 identifiers of messages to delete. See deleteMessage for limitations on which messages can be deleted
  @JsonKey(name: 'message_ids')
  final List<int> messageIds;

  /// Constructs a [DeleteMessages] instance.
  const DeleteMessages({required this.chatId, required this.messageIds});

  /// Creates a [DeleteMessages] instance from a JSON map.
  factory DeleteMessages.fromJson(Map<String, dynamic> json) => _$DeleteMessagesFromJson(json);

  /// Converts a [DeleteMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeleteMessagesToJson(this);
}
