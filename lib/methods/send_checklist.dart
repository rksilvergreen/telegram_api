part of '../telegram_api.dart';

/// Use this method to send a checklist on behalf of a connected business account. On success, the sent Message is returned.
@JsonSerializable()
class SendChecklist {
  /// Unique identifier of the business connection on behalf of which the message will be sent
  @JsonKey(name: 'business_connection_id')
  final String businessConnectionId;

  /// Unique identifier for the target chat
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// A JSON-serialized object for the checklist to send
  final Map<String, dynamic> checklist;

  /// Sends the message silently. Users will receive a notification with no sound.
  @JsonKey(name: 'disable_notification')
  final bool? disableNotification;

  /// Protects the contents of the sent message from forwarding and saving
  @JsonKey(name: 'protect_content')
  final bool? protectContent;

  /// Unique identifier of the message effect to be added to the message
  @JsonKey(name: 'message_effect_id')
  final String? messageEffectId;

  /// A JSON-serialized object for description of the message to reply to
  @JsonKey(name: 'reply_parameters')
  final Map<String, dynamic>? replyParameters;

  /// A JSON-serialized object for an inline keyboard
  @JsonKey(name: 'reply_markup')
  final InlineKeyboardMarkup? replyMarkup;

  /// Constructs a [SendChecklist] instance.
  const SendChecklist({
    required this.businessConnectionId,
    required this.chatId,
    required this.checklist,
    this.disableNotification,
    this.protectContent,
    this.messageEffectId,
    this.replyParameters,
    this.replyMarkup,
  });

  /// Creates a [SendChecklist] instance from a JSON map.
  factory SendChecklist.fromJson(Map<String, dynamic> json) => _$SendChecklistFromJson(json);

  /// Converts a [SendChecklist] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendChecklistToJson(this);
}
