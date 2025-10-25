part of '../telegram_api.dart';

/// Use this method to forward messages of any kind. Service messages and messages with protected content can't be forwarded. On success, the sent Message is returned.
@JsonSerializable()
class ForwardMessage {
  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be forwarded; required if the message is forwarded to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Unique identifier for the chat where the original message was sent (or channel username in the format @channelusername)
  @JsonKey(name: 'from_chat_id')
  final int fromChatId;

  /// New start timestamp for the forwarded video in the message
  @JsonKey(name: 'video_start_timestamp')
  final int? videoStartTimestamp;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the forwarded message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// A JSON-serialized object containing the parameters of the suggested post to send; for direct messages chats only
  @JsonKey(name: 'suggested_post_parameters')
  final SuggestedPostParameters? suggestedPostParameters;

  /// Message identifier in the chat specified in from_chat_id
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Constructs a [ForwardMessage] instance.
  const ForwardMessage({
    required this.chatId,
    required this.fromChatId,
    required this.messageId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.videoStartTimestamp,
    this.disableNotification,
    this.protectContent,
    this.suggestedPostParameters,
  });

  /// Creates a [ForwardMessage] instance from a JSON map.
  factory ForwardMessage.fromJson(Map<String, dynamic> json) => _$ForwardMessageFromJson(json);

  /// Converts a [ForwardMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$ForwardMessageToJson(this);
}
