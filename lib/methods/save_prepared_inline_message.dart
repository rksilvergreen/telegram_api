part of '../telegram_api.dart';

/// Stores a message that can be sent by a user of a Mini App. Returns a PreparedInlineMessage object.
@JsonSerializable()
class SavePreparedInlineMessage {
  /// Unique identifier of the target user that can use the prepared message
  @JsonKey(name: 'user_id')
  final int userId;

  /// A JSON-serialized object describing the message to be sent
  @InlineQueryResultConverter()
  final InlineQueryResult result;

  /// Pass True if the message can be sent to private chats with users
  @JsonKey(name: 'allow_user_chats')
  final bool? allowUserChats;

  /// Pass True if the message can be sent to private chats with bots
  @JsonKey(name: 'allow_bot_chats')
  final bool? allowBotChats;

  /// Pass True if the message can be sent to group and supergroup chats
  @JsonKey(name: 'allow_group_chats')
  final bool? allowGroupChats;

  /// Pass True if the message can be sent to channel chats
  @JsonKey(name: 'allow_channel_chats')
  final bool? allowChannelChats;

  /// Constructs a [SavePreparedInlineMessage] instance.
  const SavePreparedInlineMessage({
    required this.userId,
    required this.result,
    this.allowUserChats,
    this.allowBotChats,
    this.allowGroupChats,
    this.allowChannelChats,
  });

  /// Creates a [SavePreparedInlineMessage] instance from a JSON map.
  factory SavePreparedInlineMessage.fromJson(Map<String, dynamic> json) => _$SavePreparedInlineMessageFromJson(json);

  /// Converts a [SavePreparedInlineMessage] instance to a JSON map.
  Map<String, dynamic> toJson() => _$SavePreparedInlineMessageToJson(this);
}
