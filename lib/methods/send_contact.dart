part of '../telegram_api.dart';

/// Use this method to send phone contacts. On success, the sent Message is returned.
@JsonSerializable()
class SendContact {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target channel (in the format @channelusername)
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread (topic) of the forum; for forum supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Identifier of the direct messages topic to which the message will be sent; required if the message is sent to a direct messages chat
  @JsonKey(name: 'direct_messages_topic_id')
  final int? directMessagesTopicId;

  /// Contact's phone number
  @JsonKey(name: 'phone_number')
  final String phoneNumber;

  /// Contact's first name
  @JsonKey(name: 'first_name')
  final String firstName;

  /// Contact's last name
  @JsonKey(name: 'last_name')
  final String? lastName;

  /// Additional data about the contact in the form of a vCard, 0-2048 bytes
  final String? vcard;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Pass True to allow up to 1000 messages per second, ignoring broadcasting limits for a fee of 0.1 Telegram Stars per message. The relevant Stars will be withdrawn from the bot's balance
  @JsonKey(name: 'allow_paid_broadcast')
  final bool? allowPaidBroadcast;

  /// Unique identifier of the message effect to be added to the message; for private chats only
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// A JSON-serialized object containing the parameters of the suggested post to send; for direct messages chats only. If the message is sent as a reply to another suggested post, then that suggested post is automatically declined.
  @JsonKey(name: 'suggested_post_parameters')
  final SuggestedPostParameters? suggestedPostParameters;

  /// Description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// Additional interface options. A JSON-serialized object for an inline keyboard, custom reply keyboard, instructions to remove a reply keyboard or to force a reply from the user
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendContact] instance.
  const SendContact({
    required this.chatId,
    required this.phoneNumber,
    required this.firstName,
    this.businessConnectionId,
    this.messageThreadId,
    this.directMessagesTopicId,
    this.lastName,
    this.vcard,
    this.disableNotification,
    this.protectContent,
    this.allowPaidBroadcast,
    this.messageEffectId,
    this.suggestedPostParameters,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendContact] instance from a JSON map.
  factory SendContact.fromJson(Map<String, dynamic> json) => _$SendContactFromJson(json);

  /// Converts a [SendContact] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendContactToJson(this);
}
