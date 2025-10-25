part of '../telegram_api.dart';

/// Use this method to forward multiple messages of any kind. If some of the specified messages can't be found or forwarded, they are skipped. Service messages and messages with protected content can't be forwarded. Album grouping is kept for forwarded messages. On success, an array of MessageId of the sent messages is returned.
@JsonSerializable()
class ForwardMessages {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the messages will be forwarded; required if the messages are forwarded to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Unique identifier for the chat where the original messages were sent (or channel username in the format @channelusername)
  @JsonKey(name: 'from_chat_id')
  final int fromChatId;

  /// A JSON-serialized list of 1-100 identifiers of messages in the chat from_chat_id to forward. The identifiers must be specified in a strictly increasing order.
  @JsonKey(name: 'message_ids')
  final List<int> messageIds;

  /// Sends the messages silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the forwarded messages from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Constructs a [ForwardMessages] instance.
  const ForwardMessages({
    required this.chatId,
    required this.fromChatId,
    required this.messageIds,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.disableNotification,
    this.protectContent,
  });

  /// Creates a [ForwardMessages] instance from a JSON map.
  factory ForwardMessages.fromJson(Map<String, dynamic> json) => _$ForwardMessagesFromJson(json);

  /// Converts a [ForwardMessages] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForwardMessagesToJson(this);
}
