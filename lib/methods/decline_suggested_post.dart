part of '../telegram_api.dart';

/// Use this method to decline a suggested post in a direct messages chat. The bot must have the 'can_manage_direct_messages' administrator right in the corresponding channel chat. Returns True on success.
@JsonSerializable()
class DeclineSuggestedPost {
  /// Unique identifier for the target direct messages chat
  @JsonKey(name: 'chat_id')
  final int chatId;

  /// Identifier of a suggested post message to decline
  @JsonKey(name: 'message_id')
  final int messageId;

  /// Comment for the creator of the suggested post; 0-128 characters
  final String? comment;

  /// Constructs a [DeclineSuggestedPost] instance.
  const DeclineSuggestedPost({required this.chatId, required this.messageId, this.comment});

  /// Creates a [DeclineSuggestedPost] instance from a JSON map.
  factory DeclineSuggestedPost.fromJson(Map<String, dynamic> json) => _$DeclineSuggestedPostFromJson(json);

  /// Converts a [DeclineSuggestedPost] instance to a JSON map.
  Map<String, dynamic> toJson() => _$DeclineSuggestedPostToJson(this);
}
