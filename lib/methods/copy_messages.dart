part of '../telegram_api.dart';

/// Use this method to copy messages of any kind. If some of the specified messages can't be found or copied, they are skipped. Service messages, paid media messages, giveaway messages, giveaway winners messages, and invoice messages can't be copied. A quiz poll can be copied only if the value of the field correct_option_id is known to the bot. The method is analogous to the method forwardMessages, but the copied messages don't have a link to the original message. Album grouping is kept for copied messages. On success, an array of MessageId of the sent messages is returned.
@JsonSerializable()
class CopyMessages {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the messages will be sent; required if the messages are sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Unique identifier for the chat where the original messages were sent (or channel username in the format @channelusername)
  @JsonKey(name: 'from_chat_id')
  final int fromChatId;

  /// A JSON-serialized list of 1-100 identifiers of messages in the chat from_chat_id to copy. The identifiers must be specified in a strictly increasing order.
  @JsonKey(name: 'message_ids')
  final List<int> messageIds;

  /// Sends the messages silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent messages from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to copy the messages without their captions
  @JsonKey(name: 'remove_caption')
  final bool? removeCaption;

  /// Constructs a [CopyMessages] instance.
  const CopyMessages({
    required this.chatId,
    required this.fromChatId,
    required this.messageIds,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.disableNotification,
    this.protectContent,
    this.removeCaption,
  });

  /// Creates a [CopyMessages] instance from a JSON map.
  factory CopyMessages.fromJson(Map<String, dynamic> json) => _$CopyMessagesFromJson(json);

  /// Converts a [CopyMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$CopyMessagesToJson(this);
}
