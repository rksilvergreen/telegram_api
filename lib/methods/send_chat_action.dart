part of '../telegram_api.dart';

/// Use this method when you need to tell the user that something is happening on the bot's side. The status is set for 5 seconds or less (when a message arrives from your bot, Telegram clients clear its typing status). Returns True on success. We only recommend using this method when a response from the bot will take a noticeable amount of time to arrive.
@JsonSerializable()
class SendChatAction {
  /// Unique identifier of the business connection on behalf of which the action will be sent
  @JsonKey(name: 'business_connection_id')
  final String? businessConnectionId;

  /// Unique identifier for the target chat or username of the target supergroup (in the format @supergroupusername). Channel chats and channel direct messages chats aren't supported.
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Unique identifier for the target message thread; for supergroups only
  @JsonKey(name: 'message_thread_id')
  final int? messageThreadId;

  /// Type of action to broadcast. Choose one, depending on what the user is about to receive: typing for text messages, upload_photo for photos, record_video or upload_video for videos, record_voice or upload_voice for voice notes, upload_document for general files, choose_sticker for stickers, find_location for location data, record_video_note or upload_video_note for video notes.
  final String action;

  /// Constructs a [SendChatAction] instance.
  const SendChatAction({required this.chatId, required this.action, this.businessConnectionId, this.messageThreadId});

  /// Creates a [SendChatAction] instance from a JSON map.
  factory SendChatAction.fromJson(Map<String, dynamic> json) => _$SendChatActionFromJson(json);

  /// Converts a [SendChatAction] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SendChatActionToJson(this);
}
