part of '../telegram_api.dart';

/// Use this method to send a group of photos, videos, documents or audios as an album. Documents and audio files can be only grouped in an album with messages of the same type. On success, an array of Message objects that were sent is returned.
@JsonSerializable()
class SendMediaGroup {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the messages will be sent; required if the messages are sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// A JSON-serialized array describing messages to be sent, must include 2-10 items
  final List<InputMediaAudio> media;

  /// Sends messages silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent messages from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// Constructs a [SendMediaGroup] instance.
  const SendMediaGroup({
    required this.chatId,
    required this.media,
    this.businessConnectionId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.replyParameters,
  });

  /// Creates a [SendMediaGroup] instance from a JSON map.
  factory SendMediaGroup.fromJson(Map<String, dynamic> json) => _$SendMediaGroupFromJson(json);

  /// Converts a [SendMediaGroup] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendMediaGroupToJson(this);
}
