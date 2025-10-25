part of '../telegram_api.dart';

/// Describes reply parameters for the message that is being sent.
@JsonSerializable()
class ReplyParameters {
  /// Identifier of the message that will be replied to in the current chat, or in the chat chat_id if it is specified
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Optional. If the message to be replied to is from a different chat, unique identifier for the chat or username of the channel (in the format @channelusername). Not supported for messages sent on behalf of a business account and messages from channel direct messages chats.
  @JsonKey(name: 'chat_id')
  final int? chatId;

  /// Optional. Pass True if the message should be sent even if the specified message to be replied to is not found. Always False for replies in another chat or forum topic. Always True for messages sent on behalf of a business account.
  @JsonKey(name: 'allow_sending_without_reply')
  final bool? allowSendingWithoutReply;

  /// Optional. Quoted part of the message to be replied to; 0-1024 characters after entities parsing. The quote must be an exact substring of the message to be replied to, including bold, italic, underline, strikethrough, spoiler, and custom_emoji entities. The message will fail to send if the quote isn't found in the original message.
  final String? quote;

  /// Optional. Mode for parsing entities in the quote. See formatting options for more details.
  @JsonKey(name: 'quote_parse_mode')
  final String? quoteParseMode;

  /// Optional. A JSON-serialized list of special entities that appear in the quote. It can be specified instead of quote_parse_mode.
  @JsonKey(name: 'quote_entities')
  final List<MessageEntity>? quoteEntities;

  /// Optional. Position of the quote in the original message in UTF-16 code units
  @JsonKey(name: 'quote_position')
  final int? quotePosition;

  /// Optional. Identifier of the specific checklist task to be replied to
  @JsonKey(name: 'checklist_task_id')
  final int? checklistTaskId;

  /// Constructs a [ReplyParameters] instance.
  const ReplyParameters({
    required this.messageId,
    this.chatId,
    this.allowSendingWithoutReply,
    this.quote,
    this.quoteParseMode,
    this.quoteEntities,
    this.quotePosition,
    this.checklistTaskId,
  });

  /// Creates a [ReplyParameters] instance from a JSON map.
  factory ReplyParameters.fromJson(Map<String, dynamic> json) => _$ReplyParametersFromJson(json);

  /// Converts a [ReplyParameters] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ReplyParametersToJson(this);
}
