part of '../telegram_api.dart';

/// Use this method to edit a checklist on behalf of a connected business account. On success, the edited Message is returned.
@JsonSerializable()
class EditMessageChecklist {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier for the target chat
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message
  @JsonKey(name: 'message_id')
  final int messageId;

  /// A JSON-serialized object for the new checklist
  final Map<String, dynamic> checklist;

  /// A JSON-serialized object for the new inline keyboard for the message
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [EditMessageChecklist] instance.
  const EditMessageChecklist({
    required this.businessConnectionId,
    required this.chatId,
    required this.messageId,
    required this.checklist,
    this.replyMarkup,
  });

  /// Creates a [EditMessageChecklist] instance from a JSON map.
  factory EditMessageChecklist.fromJson(Map<String, dynamic> json) => _$EditMessageChecklistFromJson(json);

  /// Converts a [EditMessageChecklist] instance to a JSON map.
  Map<String, dynamic> toJson() => _$EditMessageChecklistToJson(this);
}
